import 'package:hoprise/routing/app_pages.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'main.dart';


  class FirebaseApi {
    final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

    /// Initialize FCM and permissions
    Future<void> initNotifications() async {
      NotificationSettings settings = await _firebaseMessaging.requestPermission();

      print('🔔 User granted permission: ${settings.authorizationStatus}');

      final fcmToken = await _firebaseMessaging.getToken();
      print('🔑 FCM Token: $fcmToken');

      await initPushNotifications();
    }

    /// Handle push notification messages
    Future<void> initPushNotifications() async {
      // App killed
      FirebaseMessaging.instance.getInitialMessage().then(handleMessage);

      // App in background, opened by tapping
      FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);

      // App in foreground
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        print("📲 [Foreground] Title: ${message.notification?.title}");
        print("📲 [Foreground] Body: ${message.notification?.body}");
        handleMessage(message);
      });
    }

    /// Handle navigation logic
    void handleMessage(RemoteMessage? message) {
      if (message == null) return;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        final context = navigatorKey.currentContext;
        if (context != null && context.mounted) {
          GoRouter.of(context).go(AppPages.NotificationShowScreen);
        } else {
          print('⚠️ Navigator context not mounted or null');
        }
      });
    }
  }
