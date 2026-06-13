import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:hoprise/providers/provider_init.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:math' as math;
import 'fcm_service.dart';
import 'package:hoprise/routing/app_routing.dart';
import 'dart:io';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

/// 🔥 Background message handler (must be top-level function)
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("📦 [Background] Title: ${message.notification?.title}");
  print("📦 [Background] Body: ${message.notification?.body}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();

  // Firebase initialization
  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyAY8Ha0HuixzI13B0pBww7nQBQ5_tEWmuw",
        authDomain: "dayjoy-pushnotification.firebaseapp.com",
        projectId: "dayjoy-pushnotification",
        storageBucket: "dayjoy-pushnotification.appspot.com",
        messagingSenderId: "718302670698",
        appId: "1:718302670698:web:097ed9da5faaeb55a6bf13",
        measurementId: "G-4QPK3HTF75",
      ),
    );
  } else {
    await Firebase.initializeApp();
  }

  usePathUrlStrategy();

  // Must register BEFORE calling FirebaseApi.init()
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  await FirebaseMessaging.instance.subscribeToTopic("all");

  // Init FCM + Notification logic
  await FirebaseApi().initNotifications();

  // Request Android 13+ notification permission
  await _requestNotificationPermission();

  runApp(
    MultiProviderInitialise(
      child: const MyApp(),
    ),
  );
}

Future<void> _requestNotificationPermission() async {
  if (await Permission.notification.isDenied) {
    final status = await Permission.notification.request();
    print('🔔 Notification permission: $status');
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      home: const GlobalRefreshIndicator(child: AppRouting()),
    );
  }
}

class GlobalRefreshIndicator extends StatelessWidget {
  final Widget child;
  const GlobalRefreshIndicator({required this.child, super.key});

  Future<void> onRefresh() async {
    await Future.delayed(const Duration(seconds: 2));
    print('🔁 Global refresh triggered');
  }

  @override
  Widget build(BuildContext context) {
    return CustomMaterialIndicator(
      onRefresh: onRefresh,
      backgroundColor: Colors.white,
      indicatorBuilder: (context, controller) {
        return Padding(
          padding: const EdgeInsets.all(6),
          child: CircularProgressIndicator(
            color: Colors.redAccent,
            value: controller.state.isLoading
                ? null
                : math.min(controller.value, 1.0),
          ),
        );
      },
      child: child,
    );
  }
}

Future<void> checkForUpdate() async {
  try {
    final info = await InAppUpdate.checkForUpdate();
    if (info.updateAvailability == UpdateAvailability.updateAvailable) {
      await InAppUpdate.performImmediateUpdate();
    }
  } catch (_) {}
}
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
