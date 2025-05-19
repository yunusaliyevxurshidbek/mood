package com.mood.mood_tracker

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews
import java.text.SimpleDateFormat
import java.util.*

import android.content.SharedPreferences

import com.google.firebase.auth.FirebaseAuth
import com.google.firebase.firestore.FirebaseFirestore

class MoodWidgetProvider : AppWidgetProvider() {

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)

        val action = intent.action
        if (action != null && action.startsWith("MOOD_")) {
            val moodIndex = action.removePrefix("MOOD_").toIntOrNull() ?: return

            val today = SimpleDateFormat("yyyy-MM-dd", Locale.getDefault()).format(Date())

            val prefs = context.getSharedPreferences("mood_widget_prefs", Context.MODE_PRIVATE)
            prefs.edit()
                .putInt("mood", moodIndex)
                .putString("date", today)
                .apply()

            val uid = FirebaseAuth.getInstance().currentUser?.uid
            if (uid != null) {
                FirebaseFirestore.getInstance()
                    .collection("users")
                    .document(uid)
                    .collection("daily_activity")
                    .document(today)
                    .set(mapOf("mood" to moodIndex, "date" to today))
            }

            val appWidgetManager = AppWidgetManager.getInstance(context)
            val thisWidget = ComponentName(context, MoodWidgetProvider::class.java)
            val appWidgetIds = appWidgetManager.getAppWidgetIds(thisWidget)

            for (id in appWidgetIds) {
                val views = buildRemoteViews(context)
                appWidgetManager.updateAppWidget(id, views)
            }
        }
    }

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        for (id in appWidgetIds) {
            val views = buildRemoteViews(context)
            appWidgetManager.updateAppWidget(id, views)
        }
    }

    private fun buildRemoteViews(ctx: Context): RemoteViews {
        val prefs = ctx.getSharedPreferences("mood_widget_prefs", Context.MODE_PRIVATE)
        val mood = prefs.getInt("mood", -1)
        val savedDate = prefs.getString("date", "") ?: ""
        val today = SimpleDateFormat("yyyy-MM-dd", Locale.getDefault()).format(Date())
        val isStale = savedDate != today

        val res = ctx.resources
        val views = RemoteViews(ctx.packageName, R.layout.mood_widget)

        enumValues<Mood>().forEach { m ->
            val idx = m.ordinal
            val imgId = res.getIdentifier("img$idx", "id", ctx.packageName)
            val base = "ic_mood_${m.name.lowercase()}"
            val name = if (!isStale && mood == idx) "${base}_selected" else base
            val drw = res.getIdentifier(name, "drawable", ctx.packageName)
            views.setImageViewResource(imgId, drw)
        }

        return views
    }
}

enum class Mood { BAD, NOTGOOD, OKAY, GOOD, GREAT }
