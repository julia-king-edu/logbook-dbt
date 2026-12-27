package com.jk.logbook

import android.app.Activity
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.widget.Button
import android.widget.SeekBar
import android.widget.TextView

class TensionWidgetConfigActivity : Activity() {
    private var appWidgetId = AppWidgetManager.INVALID_APPWIDGET_ID

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setResult(RESULT_CANCELED)

        appWidgetId = intent?.extras?.getInt(
            AppWidgetManager.EXTRA_APPWIDGET_ID,
            AppWidgetManager.INVALID_APPWIDGET_ID,
        ) ?: AppWidgetManager.INVALID_APPWIDGET_ID

        if (appWidgetId == AppWidgetManager.INVALID_APPWIDGET_ID) {
            finish()
            return
        }

        setContentView(R.layout.tension_widget_config)

        val prefs = getSharedPreferences(TensionWidgetProvider.PREFS_NAME, Context.MODE_PRIVATE)
        val initialOpacity = prefs.getInt(TensionWidgetProvider.bgAlphaKey(appWidgetId), 100)

        val label = findViewById<TextView>(R.id.config_opacity_label)
        val seekBar = findViewById<SeekBar>(R.id.config_opacity_seekbar)
        val saveButton = findViewById<Button>(R.id.config_save_button)

        seekBar.progress = initialOpacity
        label.text = "Opacity: $initialOpacity%"

        seekBar.setOnSeekBarChangeListener(object : SeekBar.OnSeekBarChangeListener {
            override fun onProgressChanged(sb: SeekBar?, progress: Int, fromUser: Boolean) {
                label.text = "Opacity: $progress%"
            }

            override fun onStartTrackingTouch(sb: SeekBar?) {}
            override fun onStopTrackingTouch(sb: SeekBar?) {}
        })

        saveButton.setOnClickListener {
            prefs.edit()
                .putInt(TensionWidgetProvider.bgAlphaKey(appWidgetId), seekBar.progress)
                .apply()

            val manager = AppWidgetManager.getInstance(this)
            TensionWidgetProvider.updateWidget(this, manager, appWidgetId)

            val resultValue = Intent().putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, appWidgetId)
            setResult(RESULT_OK, resultValue)
            finish()
        }
    }
}
