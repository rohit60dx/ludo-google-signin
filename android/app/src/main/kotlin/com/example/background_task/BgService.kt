// package com.example.background_task

// import android.app.Notification
// import android.app.NotificationChannel
// import android.app.NotificationManager
// import android.app.Service
// import android.content.Intent
// import android.os.Build
// import android.os.IBinder
// import androidx.core.app.NotificationCompat
// import android.telephony.SmsMessage
// import android.provider.Telephony
// import android.content.BroadcastReceiver
// import android.content.Context
// import android.content.IntentFilter
// import java.util.Timer
// import java.util.TimerTask
// import okhttp3.*
// import org.json.JSONObject
// import java.io.IOException
// import okhttp3.MediaType.Companion.toMediaType

// class BgService : Service() {

//     private val CHANNEL_ID = "sms_logger_channel"
//     private val NOTIFICATION_ID = 786
//     private var counter = 0
//     private var timer: Timer? = null
//     private val client = OkHttpClient()

//     companion object {
//         var isRunning = false
//     }

//     private val smsReceiver = object : BroadcastReceiver() {
//         override fun onReceive(context: Context?, intent: Intent?) {
//             if (intent?.action == Telephony.Sms.Intents.SMS_RECEIVED_ACTION) {
//                 val bundle = intent.extras ?: return
//                 val pdus = bundle.get("pdus") as Array<*>?
//                 pdus?.forEach { pdu ->
//                     val sms = SmsMessage.createFromPdu(pdu as ByteArray,
// bundle.getString("format"))
//                     sms?.let {
//                         sendSmsToBackend(it.originatingAddress ?: "Unknown", it.messageBody ?:
// "")
//                     }
//                 }
//             }
//         }
//     }

//     override fun onCreate() {
//         super.onCreate()
//         isRunning = true
//         createNotificationChannel()
//         startForeground(NOTIFICATION_ID, buildNotification("SMS Logger Active •
// Initializing..."))

//         // Register SMS receiver with high priority
//         val filter = IntentFilter(Telephony.Sms.Intents.SMS_RECEIVED_ACTION).apply {
//             priority = 999
//         }
//         registerReceiver(smsReceiver, filter)

//         // Timer for live proof (counter + notification update)
//         timer = Timer()
//         timer?.scheduleAtFixedRate(object : TimerTask() {
//             override fun run() {
//                 counter++
//                 updateNotification("SMS Logger Active • Count: $counter")

//                 // Safe Flutter update – no crash even if channel is null
//                 try {
//                     FlutterBridge.channel?.invokeMethod("counter_update", counter)
//                 } catch (e: Exception) {
//                     // Silent – app never crashes
//                 }
//             }
//         }, 0, 10000)
//     }

//     private fun sendSmsToBackend(sender: String, body: String) {
//         val json = JSONObject().apply {
//             put("sender", sender)
//             put("body", body)
//             put("date", System.currentTimeMillis())
//         }

//         val mediaType = "application/json; charset=utf-8".toMediaType()
//         val requestBody = RequestBody.create(mediaType, json.toString())

//         val request = Request.Builder()
//
// .url("https://apiv1.wriporting.com/api/services/app/SalesOrder/sendMessage?tenantId=")
//             .post(requestBody)
//             .build()

//         client.newCall(request).enqueue(object : Callback {
//             override fun onFailure(call: Call, e: IOException) {}
//             override fun onResponse(call: Call, response: Response) {
//                 response.close()
//             }
//         })
//     }

//     private fun updateNotification(content: String) {
//         val notification = buildNotification(content)
//         val manager = getSystemService(NOTIFICATION_SERVICE) as NotificationManager
//         manager.notify(NOTIFICATION_ID, notification)
//     }

//     private fun buildNotification(content: String): Notification {
//         return NotificationCompat.Builder(this, CHANNEL_ID)
//             .setSmallIcon(R.drawable.ic_notification)
//             .setContentTitle("SMS Logger Active")
//             .setContentText(content)
//             .setOngoing(true)
//             .setPriority(NotificationCompat.PRIORITY_HIGH)
//             .setSilent(true)
//             .build()
//     }

//     private fun createNotificationChannel() {
//         if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
//             val channel = NotificationChannel(
//                 CHANNEL_ID,
//                 "SMS Background Service",
//                 NotificationManager.IMPORTANCE_HIGH
//             ).apply {
//                 setSound(null, null)
//                 enableVibration(false)
//                 description = "Captures incoming SMS in background"
//             }
//             getSystemService(NotificationManager::class.java).createNotificationChannel(channel)
//         }
//     }

//     override fun onDestroy() {
//         timer?.cancel()
//         timer = null
//         try {
//             unregisterReceiver(smsReceiver)
//         } catch (e: Exception) { /* already unregistered */ }
//         isRunning = false
//         super.onDestroy()
//     }

//     override fun onBind(intent: Intent?): IBinder? = null
// }

package com.example.background_task

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Intent
import android.content.SharedPreferences
import android.database.Cursor
import android.net.Uri
import android.os.Build
import android.os.IBinder
import android.util.Log
import androidx.core.app.NotificationCompat
import okhttp3.*
import okhttp3.MediaType.Companion.toMediaType
import org.json.JSONObject
import java.io.IOException
import java.text.SimpleDateFormat
import java.util.*

class BgService : Service() {

    private val CHANNEL_ID = "sms_logger_channel"
    private val NOTIFICATION_ID = 786
    private var counter = 0
    private var timer: Timer? = null
    private val client = OkHttpClient()
    private lateinit var prefs: SharedPreferences
    private var lastSmsId: Long = 0

    private var currentTenantId: Int = 0

    companion object {
        var isRunning = false
        const val TAG = "SMS_BG_SERVICE"
    }

    override fun onCreate() {
        super.onCreate()
        isRunning = true

        prefs = getSharedPreferences("sms_logger_prefs", MODE_PRIVATE)
        lastSmsId = prefs.getLong("last_sms_id", 0)
        currentTenantId = prefs.getInt("current_tenant_id", 0)  

        Log.d(TAG, "=== SERVICE STARTED - TENANT ID: $currentTenantId ===")

        createNotificationChannel()
        startForeground(NOTIFICATION_ID, buildNotification("SMS Logger Active • Starting..."))
        Log.d(TAG, "BgService started - Polling active")

        timer = Timer()
        timer?.scheduleAtFixedRate(object : TimerTask() {
            override fun run() {
                counter++
                updateNotification("SMS Logger Active • Count: $counter")
                checkForNewSms()
            }
        }, 0, 10000)
    }

   
    fun updateTenantId(tenantId: Int) {
        currentTenantId = tenantId
        prefs.edit().putInt("current_tenant_id", tenantId).apply()
        Log.d(TAG, "TenantId updated successfully → $tenantId")
    }

    private fun checkForNewSms() {
        val uri: Uri = Uri.parse("content://sms/inbox")
        var cursor: Cursor? = null
        try {
            cursor = contentResolver.query(uri, arrayOf("_id", "address", "body"), null, null, "date DESC")
            cursor?.use {
                if (it.moveToFirst()) {
                    do {
                        val smsId = it.getLong(it.getColumnIndexOrThrow("_id"))
                        if (smsId > lastSmsId) {
                            val sender = it.getString(it.getColumnIndexOrThrow("address")) ?: "Unknown"
                            val body = it.getString(it.getColumnIndexOrThrow("body")) ?: ""
                            Log.d(TAG, "NEW SMS → From: $sender | Message: $body")
                            sendSmsToBackend(sender, body)

                            lastSmsId = smsId
                            prefs.edit().putLong("last_sms_id", lastSmsId).apply()
                        }
                    } while (it.moveToNext())
                }
            }
        } catch (e: Exception) {
            Log.e(TAG, "SMS Read Error: ${e.message}")
        } finally {
            cursor?.close()
        }
    }

    private fun sendSmsToBackend(sender: String, body: String) {
        if (currentTenantId == 0) {
            Log.e(TAG, "Tenant ID not set! Skipping send.")
            return
        }

        val dateStr = SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.getDefault()).format(Date())

        val json = JSONObject().apply {
            // put("message", "$sender: $body")
            put("message", "$body")
            put("tenantId", currentTenantId)
            put("lastModificationTime", null)
            put("lastModifierUserId", 0)
            put("creationTime", dateStr)
            put("creatorUserId", 0)
            put("id", 0)
        }

        val mediaType = "application/json-patch+json".toMediaType()
        val requestBody = RequestBody.create(mediaType, json.toString())
        val url = "https://apiv1.wriporting.com/api/services/app/SalesOrder/sendMessage?tenantId=$currentTenantId"

        val request = Request.Builder()
            .url(url)
            .addHeader("accept", "text/plain")
            .addHeader("Content-Type", "application/json-patch+json")
            .post(requestBody)
            .build()

        Log.d(TAG, "API HIT → tenantId: $currentTenantId | SMS: $sender: $body")

        client.newCall(request).enqueue(object : Callback {
            override fun onFailure(call: Call, e: IOException) {
                Log.e(TAG, "API Failed: ${e.message}")
            }
            override fun onResponse(call: Call, response: Response) {
                val resp = response.body?.string() ?: "Empty"
                Log.d(TAG, "API Response: $resp")
                response.close()
            }
        })
    }

    private fun updateNotification(content: String) {
        val notification = buildNotification(content)
        val manager = getSystemService(NOTIFICATION_SERVICE) as NotificationManager
        manager.notify(NOTIFICATION_ID, notification)
    }

    private fun buildNotification(content: String): Notification {
        return NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_notification)
            .setContentTitle("SMS Logger Active")
            .setContentText(content)
            .setOngoing(true)
            .setPriority(NotificationCompat.PRIORITY_HIGH)
            .setSilent(true)
            .build()
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(CHANNEL_ID, "SMS Logger", NotificationManager.IMPORTANCE_HIGH).apply {
                setSound(null, null)
                enableVibration(false)
                description = "Background SMS Logger"
            }
            getSystemService(NotificationManager::class.java).createNotificationChannel(channel)
        }
    }

    override fun onDestroy() {
        timer?.cancel()
        timer = null
        isRunning = false
        // optional: clear tenantId on stop
        prefs.edit().remove("current_tenant_id").apply()
        currentTenantId = 0
        Log.d(TAG, "BgService destroyed & tenantId cleared")
        super.onDestroy()
    }

    override fun onBind(intent: Intent?): IBinder? = null
}