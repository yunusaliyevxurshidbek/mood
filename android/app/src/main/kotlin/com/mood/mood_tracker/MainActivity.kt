package com.mood.mood_tracker

import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.SharedPreferences
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.mood.mood_tracker/widget"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "updateWidget") {
                    val mood = call.argument<Int>("mood") ?: -1
                    val date = call.argument<String>("date") ?: ""
                    saveToPrefs(this, mood, date)
                    updateAllWidgets(this)
                    result.success(null)
                } else {
                    result.notImplemented()
                }
            }
    }

    private fun saveToPrefs(ctx: Context, mood: Int, date: String) {
        val prefs: SharedPreferences =
            ctx.getSharedPreferences("mood_widget_prefs", Context.MODE_PRIVATE)
        prefs.edit()
            .putInt("mood", mood)
            .putString("date", date)
            .apply()
    }

    private fun updateAllWidgets(ctx: Context) {
        val mgr = AppWidgetManager.getInstance(ctx)
        val ids = mgr.getAppWidgetIds(
            ComponentName(ctx, MoodWidgetProvider::class.java)
        )
        // trigger onUpdate
        mgr.notifyAppWidgetViewDataChanged(ids, R.id.img0) // any viewId
        val intent = android.content.Intent(ctx, MoodWidgetProvider::class.java)
        intent.action = AppWidgetManager.ACTION_APPWIDGET_UPDATE
        intent.putExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS, ids)
        ctx.sendBroadcast(intent)
    }
}
