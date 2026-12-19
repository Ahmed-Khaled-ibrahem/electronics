package com.electronics.by.ahmed.electronics

import android.app.Activity
import android.content.ClipData
import android.content.Intent
import android.net.Uri
import androidx.core.content.FileProvider
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File

/**
 * Shares plain text with the app icon as the share sheet's preview.
 * share_plus can't set a preview image for text.
 */
class ShareHandler(private val activity: Activity, messenger: BinaryMessenger) :
    MethodChannel.MethodCallHandler {
    private val channel = MethodChannel(messenger, "electronics/share")

    init {
        channel.setMethodCallHandler(this)
    }

    fun dispose() = channel.setMethodCallHandler(null)

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        if (call.method != "shareText") return result.notImplemented()
        try {
            share(call.argument<String>("text")!!, call.argument<String>("title")!!)
            result.success(null)
        } catch (e: Exception) {
            result.error("share_failed", e.message, null)
        }
    }

    private fun share(text: String, title: String) {
        val intent = Intent(Intent.ACTION_SEND).apply {
            type = "text/plain"
            putExtra(Intent.EXTRA_TEXT, text)
            putExtra(Intent.EXTRA_SUBJECT, title)
            putExtra(Intent.EXTRA_TITLE, title)
            // Only a preview: the receiving app still gets plain text.
            clipData = ClipData.newUri(activity.contentResolver, title, iconUri())
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
        activity.startActivity(Intent.createChooser(intent, null))
    }

    /** The launcher icon, served by share_plus's FileProvider (its cache folder). */
    private fun iconUri(): Uri {
        val folder = File(activity.cacheDir, "share_plus").apply { mkdirs() }
        val file = File(folder, "app_icon.png")
        activity.resources.openRawResource(R.mipmap.launcher_icon).use { input ->
            file.outputStream().use { input.copyTo(it) }
        }
        return FileProvider.getUriForFile(
            activity,
            "${activity.packageName}.flutter.share_provider",
            file,
        )
    }
}
