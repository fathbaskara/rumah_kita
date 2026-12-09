package id.rumahkita.rumah_kita

import android.app.Activity
import android.app.KeyguardManager
import android.content.Context
import android.content.Intent
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.os.Build
import android.os.Bundle
import android.view.Gravity
import android.view.WindowManager
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView

class PrayerAlarmActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
            setShowWhenLocked(true)
            setTurnScreenOn(true)
            val km = getSystemService(Context.KEYGUARD_SERVICE) as KeyguardManager
            km.requestDismissKeyguard(this, null)
        } else {
            @Suppress("DEPRECATION")
            window.addFlags(
                WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                    WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON or
                    WindowManager.LayoutParams.FLAG_DISMISS_KEYGUARD
            )
        }
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)

        val title = intent.getStringExtra("title") ?: "Alarm Sholat"
        val body = intent.getStringExtra("body") ?: "Waktunya bersiap untuk sholat"
        val sound = intent.getBooleanExtra("sound", true)
        val vibrate = intent.getBooleanExtra("vibrate", true)

        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
            setBackgroundColor(Color.parseColor("#0B1F1E"))
            setPadding(64, 160, 64, 120)
        }

        val badge = TextView(this).apply {
            text = "ALARM SHOLAT • RUMAHKITA"
            setTextColor(Color.parseColor("#5EEAD4"))
            textSize = 13f
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
            letterSpacing = 0.14f
        }

        val titleView = TextView(this).apply {
            text = title
            setTextColor(Color.WHITE)
            textSize = 34f
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
            setPadding(0, 48, 0, 16)
        }

        val bodyView = TextView(this).apply {
            text = body
            setTextColor(Color.parseColor("#CBD5E1"))
            textSize = 18f
            gravity = Gravity.CENTER
            setPadding(0, 0, 0, 80)
        }

        val spacer = LinearLayout(this).apply {
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                0,
                1f
            )
        }

        val dismissBtn = Button(this).apply {
            text = "MATIKAN ALARM"
            setTextColor(Color.WHITE)
            textSize = 17f
            typeface = Typeface.DEFAULT_BOLD
            background = GradientDrawable().apply {
                setColor(Color.parseColor("#DC2626"))
                cornerRadius = 48f
            }
            setPadding(32, 36, 32, 36)
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { bottomMargin = 28 }
            setOnClickListener {
                stopService(Intent(this@PrayerAlarmActivity, PrayerAlarmService::class.java))
                finish()
            }
        }

        val snoozeBtn = Button(this).apply {
            text = "TUNDA 5 MENIT (SNOOZE)"
            setTextColor(Color.parseColor("#FEF3C7"))
            textSize = 15f
            typeface = Typeface.DEFAULT_BOLD
            background = GradientDrawable().apply {
                setColor(Color.parseColor("#1E293B"))
                setStroke(3, Color.parseColor("#F59E0B"))
                cornerRadius = 48f
            }
            setPadding(32, 32, 32, 32)
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            )
            setOnClickListener {
                stopService(Intent(this@PrayerAlarmActivity, PrayerAlarmService::class.java))
                val triggerAt = System.currentTimeMillis() + 5 * 60 * 1000L
                PrayerAlarmStore.scheduleSingle(
                    context = this@PrayerAlarmActivity,
                    id = 9901,
                    triggerAtMs = triggerAt,
                    title = "$title (Tunda)",
                    body = body,
                    sound = sound,
                    vibrate = vibrate
                )
                finish()
            }
        }

        root.addView(badge)
        root.addView(titleView)
        root.addView(bodyView)
        root.addView(spacer)
        root.addView(dismissBtn)
        root.addView(snoozeBtn)

        setContentView(root)
    }
}
