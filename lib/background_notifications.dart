// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// const String taskName = "sms10secTask";

// // =============== NOTIFICATION CLASS (Teri wali, location hata diya) ===============
// class Notifications {
//   static final Notifications _instance = Notifications._internal();
//   factory Notifications() => _instance;
//   late FlutterLocalNotificationsPlugin plugin;

//   Notifications._internal() {
//     plugin = FlutterLocalNotificationsPlugin();
//     const AndroidInitializationSettings androidInit =
//         AndroidInitializationSettings('@mipmap/ic_launcher');
//     const DarwinInitializationSettings iosInit = DarwinInitializationSettings();
//     const InitializationSettings initSettings =
//         InitializationSettings(android: androidInit, iOS: iosInit);
//     plugin.initialize(initSettings);
//   }

//   Future<void> showLiveCounter(int count) async {
//     const AndroidNotificationChannel channel = AndroidNotificationChannel(
//       'sms_live_channel',
//       'SMS Live Counter',
//       description: 'App Is running in background',
//       importance: Importance.low,
//       playSound: false,
//       enableVibration: false,
//     );

//     await plugin
//         .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(channel);

//     await plugin.show(
//       786,
//       '🚀 SMS Logger is Live',
//       'Live Counter: $count → 10 sec update!',
//       NotificationDetails(
//         android: AndroidNotificationDetails(
//           'sms_live_channel',
//           'SMS Live Counter',
//           ongoing: true,
//           priority: Priority.low,
//           importance: Importance.low,
//           usesChronometer: true,
//           chronometerCountDown: true,
//           subText: 'Will also run on App kill mode',
//         ),
//       ),
//     );
//   }

//   Future<void> cancel() async => await plugin.cancel(786);
// }