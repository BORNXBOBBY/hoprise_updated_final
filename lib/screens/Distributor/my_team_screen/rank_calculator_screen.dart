import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../model/user_model.dart';
import '../../../providers/distributor_provider.dart';

class RankCalculatorScreen extends StatefulWidget {
  const RankCalculatorScreen({super.key});

  @override
  State<RankCalculatorScreen> createState() => _RankCalculatorScreenState();
}

class _RankCalculatorScreenState extends State<RankCalculatorScreen> {
  InAppWebViewController? _webViewController;
  bool _isPageLoading = true;
  int _contentLoadProgress = 0;
  String? _rankcalculatorUrl;


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<DistributorProvider>().fetchWebUrldata();
      // Find the URL where page_name is "My Goal Setting"
      var data = context.read<DistributorProvider>().weburlmodeldata;
      var goalSettingPage = data.firstWhere((item) => item.pageName == "Rank Calculator", orElse: () =>
          WebUrlModel(pageId: 0, pageName: "", pageUrl: ""));
      setState(() {
       _rankcalculatorUrl = goalSettingPage.pageUrl;
      });
      checkForUpdates();
    });
  }

  Future<bool> _onWillPop() async {
    if (await _webViewController?.canGoBack() ?? false) {
      _webViewController?.goBack();
      return false;
    } else {
      return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          title: Text('RANK CALCULATOR'),
        ),
        body: Stack(
          children: [
            if (_rankcalculatorUrl != null)
            buildInAppWebView(_rankcalculatorUrl.toString()),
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
          onLoadStop: (controller, url) {
            setState(() {
              _isPageLoading = false;
            });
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
