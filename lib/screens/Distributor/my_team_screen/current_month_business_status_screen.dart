import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../model/user_model.dart';
import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';

class CurrentMonthBusinessStatusScreen extends StatefulWidget {
  const CurrentMonthBusinessStatusScreen({super.key});

  @override
  State<CurrentMonthBusinessStatusScreen> createState() => _CurrentMonthBusinessStatusScreenState();
}

class _CurrentMonthBusinessStatusScreenState extends State<CurrentMonthBusinessStatusScreen> {
  InAppWebViewController? _webViewController;
  bool _isPageLoading = true;
  int _contentLoadProgress = 0;
  String? _goalSettingUrl;
  // final String _url = 'https://www.dayjoy.in/OtherPage/RemainingPointBVM.aspx?dn=MQ%3d%3d-M2osy5VQ5fs%3d';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<DistributorProvider>().fetchWebUrldata();
      // Find the URL where page_name is "My Goal Setting"
      var data = context.read<DistributorProvider>().weburlmodeldata;
      var goalSettingPage = data.firstWhere((item) => item.pageName == "My Goal Setting", orElse: () =>
          WebUrlModel(pageId: 0, pageName: "", pageUrl: ""));
      setState(() {
        _goalSettingUrl = goalSettingPage.pageUrl;
      });
      checkForUpdates();
    });
  }

  Future<bool> _onWillPop() async {
    // Check if current web view can go back
    if (await _webViewController?.canGoBack() ?? false) {
      // If so, navigate back in the web view
      _webViewController?.goBack();
      return false; // Prevent popping the route
    } else {
      // Otherwise, allow popping the route (exiting the app or navigating to previous screen)
      return true;
    }
  }




  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<DistributorProvider>(context);
    var data = provider.weburlmodeldata;
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Current Month Business Status'),

        ),
        body: Stack(
          children: [
            if (_goalSettingUrl != null)
              buildInAppWebView(_goalSettingUrl.toString()),
            if (_isPageLoading || _contentLoadProgress < 100)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: LinearProgressIndicator(
                  value: _isPageLoading ? null : _contentLoadProgress / 100,
                  backgroundColor: Colors.grey[200],
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void checkForUpdates() async {
    try {
      await InAppUpdate.checkForUpdate().then((updateInfo) {
        if (updateInfo.updateAvailability ==
            UpdateAvailability.updateAvailable) {
          InAppUpdate.startFlexibleUpdate().then((_) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => AlertDialog(
                title: Text('Update Available'),
                content: Text(
                    'A new version is available. Would you like to update?'),
                actions: [
                  TextButton(
                    child: Text('Update'),
                    onPressed: () {
                      Navigator.pop(context);
                      InAppUpdate.completeFlexibleUpdate().then((_) {});
                    },
                  ),
                ],
              ),
            );
          });
        }
      });
    } catch (e) {
      print('Error checking for updates: $e');
    }
  }

  Widget buildInAppWebView(String url) {
    return Builder(
      builder: (BuildContext context) {
        return InAppWebView(
          initialUrlRequest: URLRequest(url: WebUri(url)),
          initialOptions: InAppWebViewGroupOptions(
            android: AndroidInAppWebViewOptions(
              useHybridComposition: true,
              cacheMode: AndroidCacheMode.LOAD_CACHE_ELSE_NETWORK,
            ),
            crossPlatform: InAppWebViewOptions(
              javaScriptEnabled: true, // Enable JavaScript
              userAgent:
              "Mozilla/5.0 (Linux; Android 10; Pixel 3 XL) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/80.0.3987.99 Mobile Safari/537.36",
            ),
          ),
          onWebViewCreated: (controller) {
            _webViewController = controller;
          },
          onLoadStart: (controller, url) {
            setState(() {
              _isPageLoading = true;
              _contentLoadProgress = 0;
            });
          },
          onLoadStop: (controller, url) async{
            setState(() {
              _isPageLoading = false;
            });
            await controller.evaluateJavascript(
              source: """
              document.querySelector('.navbar').style.display = 'none';
            """,
            );
          },
          onProgressChanged: (controller, progress) {
            setState(() {
              _contentLoadProgress = progress;
            });
          },
          onLoadError: (controller, url, code, message) {
            setState(() {
              _isPageLoading = false;
            });
            print('WebView error - URL: $url, Code: $code, Message: $message');
          },
          onConsoleMessage: (controller, consoleMessage) {
            print('Console Message: ${consoleMessage.message}');
          },
          shouldOverrideUrlLoading: (controller, navigationAction) async {
            var uri = navigationAction.request.url!;
            if (uri.scheme != 'http' &&
                uri.scheme != 'https' &&
                uri.scheme != 'file' &&
                uri.scheme != 'chrome' &&
                uri.scheme != 'data' &&
                uri.scheme != 'javascript' &&
                uri.scheme != 'about') {
              if (await canLaunch(uri.toString())) {
                await launch(uri.toString());
                return NavigationActionPolicy.CANCEL;
              }
            }
            return NavigationActionPolicy.ALLOW;
          },
          androidOnPermissionRequest: (InAppWebViewController controller,
              String origin, List<String> resources) async {
            return PermissionRequestResponse(
                resources: resources,
                action: PermissionRequestResponseAction.GRANT);
          },
          gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>[
            Factory<VerticalDragGestureRecognizer>(
                  () => VerticalDragGestureRecognizer(),
            ),
            Factory<HorizontalDragGestureRecognizer>(
                  () => HorizontalDragGestureRecognizer(),
            ),
            Factory<TapGestureRecognizer>(
                  () => TapGestureRecognizer(),
            ),
            Factory<LongPressGestureRecognizer>(
                  () => LongPressGestureRecognizer(),
            ),
          ].toSet(),
        );
      },
    );
  }
}