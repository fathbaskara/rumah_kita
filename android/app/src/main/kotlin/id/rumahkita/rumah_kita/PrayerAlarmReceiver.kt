package id.rumahkita.rumah_kita

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import org.json.JSONArray
import org.json.JSONObject

class PrayerAlarmReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        when (intent.action) {
            Intent.ACTION_BOOT_COMPLETED,
            Intent.ACTION_TIME_CHANGED,
            Intent.ACTION_TIMEZONE_CHANGED,
            Intent.ACTION_MY_PACKAGE_REPLACED -> {
                PrayerAlarmStore.rescheduleFromPrefs(context)
            }
            ACTION_FIRE_ALARM -> {
                val svcIntent = Intent(context, PrayerAlarmService::class.java).apply {
                    putExtra("title", intent.getStringExtra("title") ?: "Alarm Sholat")
                    putExtra("body", intent.getStringExtra("body") ?: "Waktunya bersiap untuk sholat")
                    putExtra("sound", intent.getBooleanExtra("sound", true))
                    putExtra("vibrate", intent.getBooleanExtra("vibrate", true))
                }
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    context.startForegroundService(svcIntent)
                } else {
                    context.startService(svcIntent)
                }
            }
        }
    }

    companion object {
        const val ACTION_FIRE_ALARM = "id.rumahkita.ACTION_FIRE_PRAYER_ALARM"
    }
}

object PrayerAlarmStore {
    private const val PREFS_NAME = "rk_native_prayer_alarms"
    private const val KEY_ALARMS_JSON = "alarms_json"

    fun cancelAll(context: Context) {
        val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        val raw = prefs.getString(KEY_ALARMS_JSON, "[]") ?: "[]"
        val am = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        try {
            val arr = JSONArray(raw)
            for (i in 0 until arr.length()) {
                val obj = arr.getJSONObject(i)
                val id = obj.optInt("id", -1)
                if (id >= 0) {
                    val pi = buildFirePendingIntent(context, id, "", "", true, true)
                    am.cancel(pi)
                }
            }
        } catch (_: Exception) {
        }
        prefs.edit().putString(KEY_ALARMS_JSON, "[]").apply()
    }

    fun scheduleAll(context: Context, items: List<Map<String, Any?>>) {
        cancelAll(context)
        val arr = JSONArray()
        val now = System.currentTimeMillis()
        for (item in items) {
            val id = (item["id"] as? Number)?.toInt() ?: continue
            val triggerAtMs = (item["triggerAtMs"] as? Number)?.toLong() ?: continue
            if (triggerAtMs <= now) continue
            val title = item["title"] as? String ?: "Alarm Sholat"
            val body = item["body"] as? String ?: ""
            val sound = item["sound"] as? Boolean ?: true
            val vibrate = item["vibrate"] as? Boolean ?: true

            scheduleSingle(context, id, triggerAtMs, title, body, sound, vibrate)
            arr.put(
                JSONObject().apply {
                    put("id", id)
                    put("triggerAtMs", triggerAtMs)
                    put("title", title)
                    put("body", body)
                    put("sound", sound)
                    put("vibrate", vibrate)
                }
            )
        }
        context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            .edit()
            .putString(KEY_ALARMS_JSON, arr.toString())
            .apply()
    }

    fun rescheduleFromPrefs(context: Context) {
        val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        val raw = prefs.getString(KEY_ALARMS_JSON, "[]") ?: "[]"
        val now = System.currentTimeMillis()
        try {
            val arr = JSONArray(raw)
            for (i in 0 until arr.length()) {
                val obj = arr.getJSONObject(i)
                val triggerAtMs = obj.optLong("triggerAtMs", 0L)
                if (triggerAtMs > now) {
                    scheduleSingle(
                        context = context,
                        id = obj.getInt("id"),
                        triggerAtMs = triggerAtMs,
                        title = obj.optString("title", "Alarm Sholat"),
                        body = obj.optString("body", ""),
                        sound = obj.optBoolean("sound", true),
                        vibrate = obj.optBoolean("vibrate", true)
                    )
                }
            }
        } catch (_: Exception) {
        }
    }

    fun scheduleSingle(
        context: Context,
        id: Int,
        triggerAtMs: Long,
        title: String,
        body: String,
        sound: Boolean,
        vibrate: Boolean
    ) {
        val am = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val firePi = buildFirePendingIntent(context, id, title, body, sound, vibrate)
        val showIntent = Intent(context, MainActivity::class.java)
        val showPi = PendingIntent.getActivity(
            context,
            id,
            showIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        val info = AlarmManager.AlarmClockInfo(triggerAtMs, showPi)
        am.setAlarmClock(info, firePi)
    }

    private fun buildFirePendingIntent(
        context: Context,
        id: Int,
        title: String,
        body: String,
        sound: Boolean,
        vibrate: Boolean
    ): PendingIntent {
        val intent = Intent(context, PrayerAlarmReceiver::class.java).apply {
            action = PrayerAlarmReceiver.ACTION_FIRE_ALARM
            putExtra("title", title)
            putExtra("body", body)
            putExtra("sound", sound)
            putExtra("vibrate", vibrate)
        }
        return PendingIntent.getBroadcast(
            context,
            id,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }
}
