package com.example.background_task

import io.flutter.plugin.common.EventChannel
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.provider.Telephony
import android.telephony.SmsMessage

class SmsReceiverPlugin : BroadcastReceiver(), EventChannel.StreamHandler {

    companion object {
        private var listener: ((SmsMessage) -> Unit)? = null

        fun setListener(context: Context, callback: (SmsMessage) -> Unit) {
            listener = callback
            val filter = IntentFilter(Telephony.Sms.Intents.SMS_RECEIVED_ACTION)
            filter.priority = 999
            context.registerReceiver(instance, filter)
        }

        private val instance = SmsReceiverPlugin()
    }

    override fun onReceive(context: Context?, intent: Intent?) {
        if (intent?.action == Telephony.Sms.Intents.SMS_RECEIVED_ACTION) {
            val bundle = intent.extras
            if (bundle != null) {
                val pdus = bundle.get("pdus") as Array<*>
                for (pdu in pdus) {
                    val sms = SmsMessage.createFromPdu(pdu as ByteArray)
                    listener?.invoke(sms)
                }
            }
        }
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {}
    override fun onCancel(arguments: Any?) {}
}