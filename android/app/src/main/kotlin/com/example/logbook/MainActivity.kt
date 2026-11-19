package com.jk.logbook

import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.jk.logbook/open_file",
        ).setMethodCallHandler { call, result ->
            if (call.method == "openPdf") {
                val path = call.argument<String>("path")
                if (path.isNullOrEmpty()) {
                    result.success(false)
                    return@setMethodCallHandler
                }
                try {
                    val uri = if (path.startsWith("content://")) {
                        Uri.parse(path)
                    } else {
                        val srcFile = File(path)
                        val shareFile = File(cacheDir, srcFile.name)
                        if (srcFile.absolutePath != shareFile.absolutePath) {
                            srcFile.copyTo(shareFile, overwrite = true)
                        }
                        FileProvider.getUriForFile(
                            this,
                            "$packageName.fileprovider",
                            shareFile,
                        )
                    }
                    val intent = Intent(Intent.ACTION_VIEW).apply {
                        setDataAndType(uri, "application/pdf")
                        addFlags(
                            Intent.FLAG_GRANT_READ_URI_PERMISSION or
                                Intent.FLAG_ACTIVITY_NEW_TASK,
                        )
                    }
                    startActivity(intent)
                    result.success(true)
                } catch (_: ActivityNotFoundException) {
                    result.success(false)
                } catch (_: Exception) {
                    result.success(false)
                }
            } else {
                result.notImplemented()
            }
        }
    }
}
