package id.rumahkita.rumah_kita

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.media.AudioAttributes
import android.media.MediaPlayer
import android.media.RingtoneManager
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.PowerManager
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import androidx.core.app.NotificationCompat

class PrayerAlarmService : Service() {
    private var mediaPlayer: MediaPlayer? = null
    private var vibrator: Vibrator? = null
    private var wakeLock: PowerManager.WakeLock? = null
    private val autoStopHandler = Handler(Looper.getMainLooper())

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_STOP -> {
                stopSelf()
                return START_NOT_STICKY
            }
            ACTION_SNOOZE -> {
                val title = intent.getStringExtra("title") ?: "Alarm Sholat"
                val body = intent.getStringExtra("body") ?: "Waktunya bersiap untuk sholat"
                val sound = intent.getBooleanExtra("sound", true)
                val vibrate = intent.getBooleanExtra("vibrate", true)
                val cleanTitle = if (title.endsWith("(Tunda)")) title else "$title (Tunda)"
                PrayerAlarmStore.scheduleSingle(
                    context = this,
                    id = 9901,
                    triggerAtMs = System.currentTimeMillis() + 5 * 60 * 1000L,
                    title = cleanTitle,
                    body = body,
                    sound = sound,
                    vibrate = vibrate
                )
                stopSelf()
                return START_NOT_STICKY
            }
        }

        val title = intent?.getStringExtra("title") ?: "Alarm Sholat"
        val body = intent?.getStringExtra("body") ?: "Waktunya bersiap untuk sholat"
        val sound = intent?.getBooleanExtra("sound", true) ?: true
        val vibrate = intent?.getBooleanExtra("vibrate", true) ?: true

        acquireWakeLock()
        ensureChannel()

        val fullScreenIntent = Intent(this, PrayerAlarmActivity::class.java).apply {
            addFlags(
                Intent.FLAG_ACTIVITY_NEW_TASK or
                    Intent.FLAG_ACTIVITY_CLEAR_TOP or
                    Intent.FLAG_ACTIVITY_NO_USER_ACTION
            )
            putExtra("title", title)
            putExtra("body", body)
            putExtra("sound", sound)
            putExtra("vibrate", vibrate)
        }
        val fullScreenPi = PendingIntent.getActivity(
            this,
            2001,
            fullScreenIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        val stopIntent = Intent(this, PrayerAlarmService::class.java).apply {
            action = ACTION_STOP
        }
        val stopPi = PendingIntent.getService(
            this,
            2002,
            stopIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        val snoozeIntent = Intent(this, PrayerAlarmService::class.java).apply {
            action = ACTION_SNOOZE
            putExtra("title", title)
            putExtra("body", body)
            putExtra("sound", sound)
            putExtra("vibrate", vibrate)
        }
        val snoozePi = PendingIntent.getService(
            this,
            2003,
            snoozeIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        val notification: Notification = NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(R.mipmap.ic_launcher)
            .setContentTitle(title)
            .setContentText(body)
            .setPriority(NotificationCompat.PRIORITY_MAX)
            .setCategory(NotificationCompat.CATEGORY_ALARM)
            .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
            .setOngoing(true)
            .setContentIntent(fullScreenPi)
            .setDeleteIntent(stopPi)
            .setFullScreenIntent(fullScreenPi, true)
            .addAction(0, "Matikan", stopPi)
            .addAction(0, "Tunda 5 Mnt", snoozePi)
            .build()

        startForeground(NOTIF_ID, notification)

        // Launch full-screen Activity directly when allowed (e.g., overlay granted or foreground)
        try {
            startActivity(fullScreenIntent)
        } catch (_: Exception) {
        }

        if (sound) startAlarmAudio()
        if (vibrate) startAlarmVibration()

        // Safety auto-stop after 5 minutes with no response
        autoStopHandler.removeCallbacksAndMessages(null)
        autoStopHandler.postDelayed({ stopSelf() }, AUTO_STOP_TIMEOUT_MS)

        return START_NOT_STICKY
    }

    private fun acquireWakeLock() {
        try {
            if (wakeLock?.isHeld == true) return
            val pm = getSystemService(Context.POWER_SERVICE) as PowerManager
            wakeLock = pm.newWakeLock(
                PowerManager.PARTIAL_WAKE_LOCK,
                "rumahkita:PrayerAlarmWakeLock"
            ).apply {
                setReferenceCounted(false)
                acquire(AUTO_STOP_TIMEOUT_MS + 5_000L)
            }
        } catch (_: Exception) {
        }
    }

    private fun startAlarmAudio() {
        try {
            mediaPlayer?.release()
            val uri = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM)
                ?: RingtoneManager.getDefaultUri(RingtoneManager.TYPE_RINGTONE)
            mediaPlayer = MediaPlayer().apply {
                setAudioAttributes(
                    AudioAttributes.Builder()
                        .setUsage(AudioAttributes.USAGE_ALARM)
                        .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                        .build()
                )
                setDataSource(this@PrayerAlarmService, uri)
                isLooping = true
                prepare()
                start()
            }
        } catch (_: Exception) {
        }
    }

    private fun startAlarmVibration() {
        try {
            val pattern = longArrayOf(0, 600, 400)
            vibrator = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                val vm = getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as VibratorManager
                vm.defaultVibrator
            } else {
                @Suppress("DEPRECATION")
                getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                vibrator?.vibrate(VibrationEffect.createWaveform(pattern, 0))
            } else {
                @Suppress("DEPRECATION")
                vibrator?.vibrate(pattern, 0)
            }
        } catch (_: Exception) {
        }
    }

    private fun ensureChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val nm = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            if (nm.getNotificationChannel(CHANNEL_ID) == null) {
                val ch = NotificationChannel(
                    CHANNEL_ID,
                    "Alarm Sholat Layar Penuh",
                    NotificationManager.IMPORTANCE_HIGH
                ).apply {
                    description = "Alarm sholat native layar penuh"
                    lockscreenVisibility = Notification.VISIBILITY_PUBLIC
                    setSound(null, null) // MediaPlayer handles USAGE_ALARM looping
                }
                nm.createNotificationChannel(ch)
            }
        }
    }

    override fun onDestroy() {
        autoStopHandler.removeCallbacksAndMessages(null)
        try {
            mediaPlayer?.stop()
            mediaPlayer?.release()
        } catch (_: Exception) {
        }
        mediaPlayer = null
        try {
            vibrator?.cancel()
        } catch (_: Exception) {
        }
        try {
            if (wakeLock?.isHeld == true) {
                wakeLock?.release()
            }
        } catch (_: Exception) {
        }
        wakeLock = null

        sendBroadcast(
            Intent(ACTION_ALARM_STOPPED).apply {
                setPackage(packageName)
            }
        )
        super.onDestroy()
    }

    companion object {
        const val CHANNEL_ID = "prayer_native_alarm_v2"
        const val NOTIF_ID = 42001
        const val ACTION_STOP = "id.rumahkita.ACTION_STOP_ALARM"
        const val ACTION_SNOOZE = "id.rumahkita.ACTION_SNOOZE_ALARM"
        const val ACTION_ALARM_STOPPED = "id.rumahkita.ACTION_PRAYER_ALARM_STOPPED"
        private const val AUTO_STOP_TIMEOUT_MS = 5 * 60 * 1000L
    }
}
