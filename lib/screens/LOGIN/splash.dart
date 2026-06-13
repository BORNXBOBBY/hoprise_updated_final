import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../constants/app_cache.dart';
import '../../../routing/app_pages.dart';
import '../../../widgets/video_player.dart';
import '../../constants/api_urls.dart';
import '../../constants/assets.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AppCache cache = AppCache();
  final Dio _apiClient = Dio();

  @override
  void initState() {
    super.initState();
    checkAppVersion(); // ✅ Version check start hoga jaise hi splash load hoga
  }

  Future<void> checkAppVersion() async {
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      String installedVersion = packageInfo.version;

      final response = await _apiClient.get(ApiUrls.getHomeData);
      if (response.statusCode == 200 && response.data["AppInfo"] != null) {
        String latestVersion = response.data["AppInfo"][0]["app_version"] ?? installedVersion;
        if (_isUpdateRequired(installedVersion, latestVersion)) {
          _showUpdateDialog(latestVersion);
        } else {
          navigateToNextScreen();
        }
      } else {
        navigateToNextScreen();
      }
    } catch (e) {
      print('Error checking version: $e');
      navigateToNextScreen(); // ❌ Prevent Crash by always proceeding
    }
  }

  bool _isUpdateRequired(String installedVersion, String latestVersion) {
    List<int> installed = installedVersion.split('.').map(int.parse).toList();
    List<int> latest = latestVersion.split('.').map(int.parse).toList();

    for (int i = 0; i < latest.length; i++) {
      if (i >= installed.length || installed[i] < latest[i]) {
        return true;
      }
    }
    return false;
  }

  void _showUpdateDialog(String latestVersion) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return UpdateDialog(
          latestVersion: latestVersion,
          onUpdateComplete: navigateToNextScreen,
        );
      },
    );
  }

  void navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: SystemUiOverlay.values);

    bool isLoggedIn = await cache.isUserLoggedIn();
    String accept = await cache.getAcceptPolicy();

    if (isLoggedIn && accept == "Y") {
      context.go(AppPages.CustomBottomNavBar);
    } else if (isLoggedIn && accept == "N") {
      context.go(AppPages.onboard);
    } else {
      context.go(AppPages.onboard);
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.splashMp4), // ✅ Full screen background image
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}

// ✅ Update Dialog Box
class UpdateDialog extends StatelessWidget {
  final String latestVersion;
  final VoidCallback onUpdateComplete;

  const UpdateDialog({Key? key, required this.latestVersion, required this.onUpdateComplete})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Update Required"),
      content: Text("A new version ($latestVersion) is available. Please update the app."),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onUpdateComplete();
          },
          child: const Text("Later"),
        ),
        ElevatedButton(
          onPressed: () async {
            final url = "https://play.google.com/store/search?q=dayjoy&c=apps&hl=en_IN";
            if (await canLaunch(url)) {
              await launch(url);
            }
          },
          child: const Text("Update Now"),
        ),
      ],
    );
  }
}

