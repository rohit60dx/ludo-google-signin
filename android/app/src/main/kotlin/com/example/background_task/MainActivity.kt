// package com.example.background_task

// import android.content.Intent
// import android.os.Build
// import io.flutter.embedding.android.FlutterActivity
// import io.flutter.embedding.engine.FlutterEngine
// import io.flutter.plugin.common.MethodChannel

// class MainActivity : FlutterActivity() {
//     private val CHANNEL = "bg_service_channel"

//     override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
//         super.configureFlutterEngine(flutterEngine)

//         val methodChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
//         FlutterBridge.channel = methodChannel

//         methodChannel.setMethodCallHandler { call, result ->
//             when (call.method) {
//                 "startService" -> {
//                     val intent = Intent(this, BgService::class.java)
//                     if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
//                         startForegroundService(intent)
//                     } else {
//                         startService(intent)
//                     }
//                     result.success(true)
//                 }
//                 "stopService" -> {
//                     stopService(Intent(this, BgService::class.java))
//                     result.success(true)
//                 }
//                 "isServiceRunning" -> result.success(BgService.isRunning)
//                 else -> result.notImplemented()
//             }
//         }
//     }
// }






package com.example.background_task

import android.content.Intent
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "bg_service_channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val methodChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)

        methodChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "startService" -> {
                    val intent = Intent(this, BgService::class.java)
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        startForegroundService(intent)
                    } else {
                        startService(intent)
                    }
                    result.success(true)
                }
                "stopService" -> {
                    stopService(Intent(this, BgService::class.java))
                    result.success(true)
                }
                "isServiceRunning" -> {
                    result.success(BgService.isRunning)
                }
                "setTenantId" -> {  // ← नया method
                    val tenantId = call.argument<Int>("tenantId") ?: 0
                    val prefs = getSharedPreferences("sms_logger_prefs", MODE_PRIVATE)
                    prefs.edit().putInt("current_tenant_id", tenantId).apply()
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }
    }
}