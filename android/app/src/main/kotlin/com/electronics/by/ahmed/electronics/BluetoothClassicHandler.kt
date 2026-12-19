package com.electronics.by.ahmed.electronics

import android.Manifest
import android.annotation.SuppressLint
import android.app.Activity
import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothSocket
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.IOException
import java.util.UUID
import java.util.concurrent.Executors

/**
 * Bluetooth Classic SPP (RFCOMM) bridge for the Classic terminal:
 * HC-05 / HC-06 modules and ESP32 `BluetoothSerial`.
 *
 * Method channel `electronics/bt_classic`:
 *   getState -> "unsupported" | "off" | "unauthorized" | "on"
 *   requestPermission -> Boolean     ("Nearby devices" on Android 12+)
 *   requestEnable -> Boolean         (system "turn on Bluetooth" dialog)
 *   openSettings                     (system Bluetooth settings, to pair)
 *   bondedDevices -> List<{name, address}>
 *   connect(address)                 (throws "connect_failed")
 *   write(bytes)                     (throws "write_failed")
 *   disconnect
 *
 * Event channel `electronics/bt_classic/events`:
 *   {type: "data", bytes: ByteArray} | {type: "disconnected", message: String?}
 *
 * Blocking socket work runs on [io]; the read loop has its own thread.
 * Results and events are always delivered on the main thread.
 */
class BluetoothClassicHandler(
    private val activity: Activity,
    messenger: BinaryMessenger,
) : MethodChannel.MethodCallHandler, EventChannel.StreamHandler {

    companion object {
        private val SPP_UUID: UUID = UUID.fromString("00001101-0000-1000-8000-00805F9B34FB")
        const val REQUEST_PERMISSION = 4101
        const val REQUEST_ENABLE = 4102
    }

    private val methods = MethodChannel(messenger, "electronics/bt_classic")
    private val events = EventChannel(messenger, "electronics/bt_classic/events")
    private val main = Handler(Looper.getMainLooper())
    private val io = Executors.newSingleThreadExecutor()

    private val adapter: BluetoothAdapter? =
        (activity.getSystemService(Context.BLUETOOTH_SERVICE) as? BluetoothManager)?.adapter

    private var sink: EventChannel.EventSink? = null

    @Volatile
    private var socket: BluetoothSocket? = null

    private var pendingPermission: MethodChannel.Result? = null
    private var pendingEnable: MethodChannel.Result? = null

    init {
        methods.setMethodCallHandler(this)
        events.setStreamHandler(this)
    }

    // ------------------------------------------------------------- channel

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "getState" -> result.success(state())
            "requestPermission" -> requestPermission(result)
            "requestEnable" -> requestEnable(result)
            "openSettings" -> {
                activity.startActivity(Intent(Settings.ACTION_BLUETOOTH_SETTINGS))
                result.success(null)
            }
            "bondedDevices" -> bondedDevices(result)
            "connect" -> connect(call.argument<String>("address"), result)
            "write" -> write(call.argument<ByteArray>("bytes"), result)
            "disconnect" -> {
                closeSocket()
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        sink = events
    }

    override fun onCancel(arguments: Any?) {
        sink = null
    }

    fun dispose() {
        closeSocket()
        io.shutdownNow()
        methods.setMethodCallHandler(null)
        events.setStreamHandler(null)
    }

    // --------------------------------------------------------- permissions

    private fun hasConnectPermission(): Boolean =
        Build.VERSION.SDK_INT < Build.VERSION_CODES.S ||
            activity.checkSelfPermission(Manifest.permission.BLUETOOTH_CONNECT) ==
            PackageManager.PERMISSION_GRANTED

    private fun state(): String = when {
        adapter == null -> "unsupported"
        !hasConnectPermission() -> "unauthorized"
        !adapter.isEnabled -> "off"
        else -> "on"
    }

    private fun requestPermission(result: MethodChannel.Result) {
        if (hasConnectPermission()) {
            result.success(true)
            return
        }
        pendingPermission?.success(false)
        pendingPermission = result
        activity.requestPermissions(
            // SCAN too: one dialog covers both, so the BLE screens don't ask again.
            arrayOf(
                Manifest.permission.BLUETOOTH_CONNECT,
                Manifest.permission.BLUETOOTH_SCAN,
            ),
            REQUEST_PERMISSION,
        )
    }

    fun onRequestPermissionsResult(requestCode: Int, grantResults: IntArray) {
        if (requestCode != REQUEST_PERMISSION) return
        val granted = grantResults.isNotEmpty() &&
            grantResults.all { it == PackageManager.PERMISSION_GRANTED }
        pendingPermission?.success(granted)
        pendingPermission = null
    }

    @SuppressLint("MissingPermission") // checked by hasConnectPermission()
    private fun requestEnable(result: MethodChannel.Result) {
        if (adapter == null || !hasConnectPermission()) {
            result.success(false)
            return
        }
        if (adapter.isEnabled) {
            result.success(true)
            return
        }
        pendingEnable?.success(false)
        pendingEnable = result
        @Suppress("DEPRECATION")
        activity.startActivityForResult(
            Intent(BluetoothAdapter.ACTION_REQUEST_ENABLE),
            REQUEST_ENABLE,
        )
    }

    fun onActivityResult(requestCode: Int, resultCode: Int) {
        if (requestCode != REQUEST_ENABLE) return
        pendingEnable?.success(resultCode == Activity.RESULT_OK)
        pendingEnable = null
    }

    // ------------------------------------------------------------- devices

    @SuppressLint("MissingPermission")
    private fun bondedDevices(result: MethodChannel.Result) {
        if (adapter == null || !hasConnectPermission()) {
            result.success(emptyList<Map<String, Any?>>())
            return
        }
        val devices = adapter.bondedDevices
            // SPP needs Classic (or dual-mode); skip BLE-only bonds.
            .filter { it.type != BluetoothDevice.DEVICE_TYPE_LE }
            .map { mapOf("name" to (it.name ?: ""), "address" to it.address) }
            .sortedBy { (it["name"] as String).lowercase() }
        result.success(devices)
    }

    // -------------------------------------------------------------- socket

    @SuppressLint("MissingPermission")
    private fun connect(address: String?, result: MethodChannel.Result) {
        val bt = adapter
        if (bt == null || address == null || !hasConnectPermission()) {
            result.error("connect_failed", "Bluetooth unavailable", null)
            return
        }
        closeSocket()
        io.execute {
            try {
                val device = bt.getRemoteDevice(address)
                // Discovery slows RFCOMM connects down a lot. Cancelling needs
                // BLUETOOTH_SCAN on Android 12+, so it is best effort.
                try {
                    bt.cancelDiscovery()
                } catch (_: SecurityException) {
                }
                val connected = openSocket(device)
                socket = connected
                startReader(connected)
                main.post { result.success(null) }
            } catch (e: Exception) {
                main.post { result.error("connect_failed", e.message ?: e.toString(), null) }
            }
        }
    }

    /**
     * Standard SPP UUID first. Some HC-05/HC-06 firmwares don't answer the
     * SDP lookup, so fall back to RFCOMM channel 1 directly (hidden API).
     */
    @SuppressLint("MissingPermission")
    private fun openSocket(device: BluetoothDevice): BluetoothSocket {
        val first = device.createRfcommSocketToServiceRecord(SPP_UUID)
        try {
            first.connect()
            return first
        } catch (e: IOException) {
            try {
                first.close()
            } catch (_: IOException) {
            }
            val fallback = device.javaClass
                .getMethod("createRfcommSocket", Int::class.javaPrimitiveType)
                .invoke(device, 1) as BluetoothSocket
            try {
                fallback.connect()
            } catch (second: IOException) {
                try {
                    fallback.close()
                } catch (_: IOException) {
                }
                throw e
            }
            return fallback
        }
    }

    private fun startReader(s: BluetoothSocket) {
        Thread({
            val buffer = ByteArray(1024)
            try {
                val input = s.inputStream
                while (true) {
                    val n = input.read(buffer)
                    if (n < 0) throw IOException("Stream closed")
                    if (n == 0) continue
                    val chunk = buffer.copyOf(n)
                    main.post { sink?.success(mapOf("type" to "data", "bytes" to chunk)) }
                }
            } catch (e: IOException) {
                // Only report drops of the live socket, not ones we closed.
                if (socket === s) {
                    socket = null
                    try {
                        s.close()
                    } catch (_: IOException) {
                    }
                    main.post {
                        sink?.success(mapOf("type" to "disconnected", "message" to e.message))
                    }
                }
            }
        }, "bt-classic-reader").start()
    }

    private fun write(bytes: ByteArray?, result: MethodChannel.Result) {
        val s = socket
        if (s == null || bytes == null) {
            result.error("write_failed", "Not connected", null)
            return
        }
        io.execute {
            try {
                s.outputStream.write(bytes)
                s.outputStream.flush()
                main.post { result.success(null) }
            } catch (e: IOException) {
                main.post { result.error("write_failed", e.message ?: e.toString(), null) }
            }
        }
    }

    private fun closeSocket() {
        val s = socket ?: return
        socket = null
        try {
            s.close()
        } catch (_: IOException) {
        }
    }
}
