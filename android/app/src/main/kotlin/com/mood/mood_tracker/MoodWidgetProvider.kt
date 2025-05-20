package com.mood.mood_tracker

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews
import java.text.SimpleDateFormat
import java.util.*
import android.app.PendingIntent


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

            val moodName = enumValues<Mood>()[moodIndex].let {
                when (it) {
                    Mood.BAD      -> "Bad"
                    Mood.NOTGOOD  -> "Not Good"
                    Mood.OKAY     -> "Okay"
                    Mood.GOOD     -> "Good"
                    Mood.GREAT    -> "Great"
                }
            }

            val uid = FirebaseAuth.getInstance().currentUser?.uid ?: return
            FirebaseFirestore.getInstance()
                .collection("users")
                .document(uid)
                .collection("daily_activity")
                .document(today)
                .set(mapOf(
                    "mood" to moodName,
                    "date" to today
                ))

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
        val rv = RemoteViews(ctx.packageName, R.layout.mood_widget)

        enumValues<Mood>().forEach { m ->
            val idx = m.ordinal

            val imgId = res.getIdentifier("img$idx", "id", ctx.packageName)

            val selected = !isStale && mood == idx

            val bgName = if (selected) "selected_bg" else "unselected_bg"
            val bgRes  = res.getIdentifier(bgName, "drawable", ctx.packageName)
            rv.setInt(imgId, "setBackgroundResource", bgRes)

            val baseName = "ic_mood_${m.name.lowercase()}"
            val drwName  = if (selected) "${baseName}_selected" else baseName
            val drwRes   = res.getIdentifier(drwName, "drawable", ctx.packageName)
            if (drwRes != 0) {
                rv.setImageViewResource(imgId, drwRes)
            }

            val clickIntent = Intent(ctx, MoodWidgetProvider::class.java).apply {
                action = "MOOD_$idx"
            }
            val pendingIntent = PendingIntent.getBroadcast(
                ctx, idx, clickIntent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            rv.setOnClickPendingIntent(imgId, pendingIntent)
        }

        return rv
    }

}

enum class Mood { BAD, NOTGOOD, OKAY, GOOD, GREAT }
