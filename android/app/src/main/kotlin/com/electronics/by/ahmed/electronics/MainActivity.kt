package com.electronics.by.ahmed.electronics

import android.content.Intent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    private var bluetoothClassic: BluetoothClassicHandler? = null
    private var share: ShareHandler? = null
    private var permissions: PermissionsHandler? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        bluetoothClassic = BluetoothClassicHandler(this, flutterEngine.dartExecutor.binaryMessenger)
        share = ShareHandler(this, flutterEngine.dartExecutor.binaryMessenger)
        permissions = PermissionsHandler(this, flutterEngine.dartExecutor.binaryMessenger)
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        bluetoothClassic?.dispose()
        bluetoothClassic = null
        share?.dispose()
        share = null
        permissions?.dispose()
        permissions = null
        super.cleanUpFlutterEngine(flutterEngine)
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        bluetoothClassic?.onRequestPermissionsResult(requestCode, grantResults)
    }

    @Deprecated("Needed for the Bluetooth enable dialog result")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        bluetoothClassic?.onActivityResult(requestCode, resultCode)
    }
}
