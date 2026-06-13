// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
//
// class LocalNotificationService {
//   static final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//   FlutterLocalNotificationsPlugin();
//
//   static Future<void> showNotification(String title, String body) async {
//     const notificationDetails = NotificationDetails(
//       android: AndroidNotificationDetails(
//         'default_channel',
//         'Default Channel',
//         importance: Importance.high,
//         priority: Priority.high,
//       ),
//     );
//
//     await _flutterLocalNotificationsPlugin.show(
//       0,
//       title,
//       body,
//       notificationDetails,
//     );
//   }
// }
