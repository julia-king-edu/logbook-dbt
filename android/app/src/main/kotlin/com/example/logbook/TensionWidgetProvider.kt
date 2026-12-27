package com.jk.logbook

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews
import androidx.core.content.ContextCompat
import org.json.JSONArray
import org.json.JSONObject
import java.util.Calendar
import java.util.Locale

class TensionWidgetProvider : AppWidgetProvider() {
    companion object {
        const val ACTION_SET_TENSION = "com.jk.logbook.ACTION_SET_TENSION"
        const val EXTRA_LEVEL = "tension_level"
        const val PREFS_NAME = "logbook_widget_prefs"
        const val KEY_INTERVAL = "interval_minutes"
        const val KEY_DAY_START_HOUR = "day_start_hour"
        const val KEY_PENDING = "pending_points_json"
        const val KEY_LAST_SLOT_MILLIS = "last_slot_millis"
        const val KEY_LAST_LEVEL = "last_level"

        fun bgAlphaKey(appWidgetId: Int): String = "bg_alpha_$appWidgetId"

        private val BUTTON_IDS = intArrayOf(
            R.id.btn_t1,
            R.id.btn_t2,
            R.id.btn_t3,
            R.id.btn_t4,
            R.id.btn_t5,
            R.id.btn_t6,
            R.id.btn_t7,
            R.id.btn_t8,
            R.id.btn_t9,
            R.id.btn_t10,
        )

        fun computeActiveSlot(intervalMinutes: Int): Calendar {
            val safeInterval = when (intervalMinutes) {
                30, 60, 120 -> intervalMinutes
                else -> 60
            }
            val cal = Calendar.getInstance()
            val totalMinutes = cal.get(Calendar.HOUR_OF_DAY) * 60 + cal.get(Calendar.MINUTE)
            val flooredMinutes = (totalMinutes / safeInterval) * safeInterval
            cal.set(Calendar.HOUR_OF_DAY, flooredMinutes / 60)
            cal.set(Calendar.MINUTE, flooredMinutes % 60)
            cal.set(Calendar.SECOND, 0)
            cal.set(Calendar.MILLISECOND, 0)
            return cal
        }

        fun updateAllWidgets(context: Context) {
            val manager = AppWidgetManager.getInstance(context)
            val ids = manager.getAppWidgetIds(
                ComponentName(context, TensionWidgetProvider::class.java),
            )
            for (id in ids) {
                updateWidget(context, manager, id)
            }
        }

        fun updateWidget(
            context: Context,
            appWidgetManager: AppWidgetManager,
            appWidgetId: Int,
        ) {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val interval = prefs.getInt(KEY_INTERVAL, 60)
            val slotCal = computeActiveSlot(interval)
            val slotMillis = slotCal.timeInMillis
            val slotLabel = String.format(
                Locale.US,
                "%02d:%02d",
                slotCal.get(Calendar.HOUR_OF_DAY),
                slotCal.get(Calendar.MINUTE),
            )

            val lastSlotMillis = prefs.getLong(KEY_LAST_SLOT_MILLIS, -1L)
            val selectedLevel = if (lastSlotMillis == slotMillis) {
                prefs.getInt(KEY_LAST_LEVEL, -1)
            } else {
                -1
            }

            val views = RemoteViews(context.packageName, R.layout.tension_widget)
            val opacityPercent = prefs.getInt(bgAlphaKey(appWidgetId), 100).coerceIn(0, 100)
            views.setInt(R.id.widget_bg_image, "setImageAlpha", (opacityPercent * 255) / 100)
            views.setTextViewText(R.id.widget_slot_label, slotLabel)

            val normalTextColor = ContextCompat.getColor(context, R.color.widget_text)
            val selectedTextColor = ContextCompat.getColor(context, R.color.widget_on_accent)

            for (level in 1..10) {
                val btnId = BUTTON_IDS[level - 1]
                val isSelected = level == selectedLevel
                val bgRes = when {
                    isSelected && level >= 7 -> R.drawable.widget_btn_selected_high
                    isSelected -> R.drawable.widget_btn_selected
                    else -> R.drawable.widget_btn_normal
                }
                views.setInt(btnId, "setBackgroundResource", bgRes)
                views.setTextColor(btnId, if (isSelected) selectedTextColor else normalTextColor)

                val intent = Intent(context, TensionWidgetProvider::class.java).apply {
                    action = ACTION_SET_TENSION
                    putExtra(EXTRA_LEVEL, level)
                }
                val pendingIntent = PendingIntent.getBroadcast(
                    context,
                    level,
                    intent,
                    PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
                )
                views.setOnClickPendingIntent(btnId, pendingIntent)
            }

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
    ) {
        for (id in appWidgetIds) {
            updateWidget(context, appWidgetManager, id)
        }
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        if (intent.action == ACTION_SET_TENSION) {
            val tappedLevel = intent.getIntExtra(EXTRA_LEVEL, -1)
            if (tappedLevel in 1..10) {
                val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
                val interval = prefs.getInt(KEY_INTERVAL, 60)
                val slotMillis = computeActiveSlot(interval).timeInMillis

                val lastSlotMillis = prefs.getLong(KEY_LAST_SLOT_MILLIS, -1L)
                val currentLevel = if (lastSlotMillis == slotMillis) {
                    prefs.getInt(KEY_LAST_LEVEL, -1)
                } else {
                    -1
                }
                // Tapping the currently highlighted level deselects/clears it (0).
                val newLevel = if (tappedLevel == currentLevel) 0 else tappedLevel

                val rawPending = prefs.getString(KEY_PENDING, "[]") ?: "[]"
                val pendingArray = try {
                    JSONArray(rawPending)
                } catch (_: Exception) {
                    JSONArray()
                }
                val entry = JSONObject().apply {
                    put("occurredAtMillis", slotMillis)
                    put("level", newLevel)
                    put("loggedAtMillis", System.currentTimeMillis())
                }
                pendingArray.put(entry)

                prefs.edit()
                    .putString(KEY_PENDING, pendingArray.toString())
                    .putLong(KEY_LAST_SLOT_MILLIS, slotMillis)
                    .putInt(KEY_LAST_LEVEL, if (newLevel == 0) -1 else newLevel)
                    .apply()

                updateAllWidgets(context)
            }
        }
    }
}
