package com.jk.logbook

import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.provider.OpenableColumns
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
                val bytes = call.argument<ByteArray>("bytes")
                val fileName = call.argument<String>("fileName")
                val safeName = (fileName?.takeIf { it.isNotBlank() } ?: "report.pdf")
                    .replace(Regex("[^a-zA-Z0-9._-]"), "_")
                try {
                    val shareFile = File(cacheDir, safeName)
                    when {
                        bytes != null && bytes.isNotEmpty() -> {
                            shareFile.writeBytes(bytes)
                        }
                        !path.isNullOrEmpty() && path.startsWith("content://") -> {
                            contentResolver.openInputStream(Uri.parse(path))?.use { input ->
                                shareFile.outputStream().use { output ->
                                    input.copyTo(output)
                                }
                            } ?: run {
                                result.success(false)
                                return@setMethodCallHandler
                            }
                        }
                        !path.isNullOrEmpty() -> {
                            val srcFile = File(path)
                            if (srcFile.absolutePath != shareFile.absolutePath) {
                                srcFile.copyTo(shareFile, overwrite = true)
                            }
                        }
                        else -> {
                            result.success(false)
                            return@setMethodCallHandler
                        }
                    }
                    val uri = FileProvider.getUriForFile(
                        this,
                        "$packageName.fileprovider",
                        shareFile,
                    )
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
            } else if (call.method == "resolvePdfDisplayPath") {
                val path = call.argument<String>("path") ?: ""
                val fallbackName = call.argument<String>("fileName") ?: "report.pdf"
                if (path.startsWith("content://")) {
                    val uri = Uri.parse(path)
                    var displayName: String? = null
                    try {
                        contentResolver.query(
                            uri,
                            arrayOf(OpenableColumns.DISPLAY_NAME),
                            null,
                            null,
                            null,
                        )?.use { cursor ->
                            if (cursor.moveToFirst()) {
                                val idx = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                                if (idx >= 0) displayName = cursor.getString(idx)
                            }
                        }
                    } catch (_: Exception) {}
                    val name = displayName?.takeIf { it.isNotBlank() } ?: fallbackName
                    val lastSeg = uri.lastPathSegment ?: ""
                    if (lastSeg.startsWith("primary:")) {
                        result.success("/storage/emulated/0/${lastSeg.removePrefix("primary:")}")
                    } else if (uri.authority?.contains("downloads") == true) {
                        result.success("/storage/emulated/0/Download/$name")
                    } else {
                        result.success(name)
                    }
                } else if (path.startsWith("/document/")) {
                    result.success(fallbackName)
                } else {
                    result.success(path.ifBlank { fallbackName })
                }
            } else if (call.method == "openUrl") {
                val url = call.argument<String>("url")
                if (url.isNullOrBlank() || !url.startsWith("https://")) {
                    result.success(false)
                    return@setMethodCallHandler
                }
                try {
                    val intent = Intent(Intent.ACTION_VIEW, Uri.parse(url)).apply {
                        addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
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

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.jk.logbook/timezone",
        ).setMethodCallHandler { call, result ->
            if (call.method == "getLocalTimeZone") {
                result.success(java.util.TimeZone.getDefault().id)
            } else {
                result.notImplemented()
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.jk.logbook/widget",
        ).setMethodCallHandler { call, result ->
            val prefs = getSharedPreferences(
                TensionWidgetProvider.PREFS_NAME,
                android.content.Context.MODE_PRIVATE,
            )
            when (call.method) {
                "drainPendingPoints" -> {
                    val raw = prefs.getString(TensionWidgetProvider.KEY_PENDING, "[]") ?: "[]"
                    prefs.edit().putString(TensionWidgetProvider.KEY_PENDING, "[]").apply()
                    result.success(raw)
                }
                "syncConfig" -> {
                    val interval = call.argument<Int>("intervalMinutes") ?: 60
                    val dayStartHour = call.argument<Int>("dayStartHour") ?: 4
                    val currentSlotMillis = call.argument<Long>("currentSlotMillis")
                        ?: (call.argument<Int>("currentSlotMillis")?.toLong() ?: -1L)
                    val currentLevel = call.argument<Int>("currentLevel") ?: -1
                    prefs.edit()
                        .putInt(TensionWidgetProvider.KEY_INTERVAL, interval)
                        .putInt(TensionWidgetProvider.KEY_DAY_START_HOUR, dayStartHour)
                        .putLong(TensionWidgetProvider.KEY_LAST_SLOT_MILLIS, currentSlotMillis)
                        .putInt(TensionWidgetProvider.KEY_LAST_LEVEL, currentLevel)
                        .apply()
                    TensionWidgetProvider.updateAllWidgets(this)
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }
    }
}
