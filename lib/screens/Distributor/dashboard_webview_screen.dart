import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:url_launcher/url_launcher.dart';

class DashboardWebviewScreen extends StatefulWidget {
  final String url;

  const DashboardWebviewScreen({super.key, required this.url});

  @override
  State<DashboardWebviewScreen> createState() => _DashboardWebviewScreenState();
}

class _DashboardWebviewScreenState extends State<DashboardWebviewScreen> {
  InAppWebViewController? _webViewController;
  bool _isPageLoading = true;
  int _contentLoadProgress = 0;

  @override
  void initState() {
    super.initState();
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
          title: Text('Offer Details'),
        ),
        body: Stack(
          children: [
            buildInAppWebView(widget.url),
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

  Widget buildInAppWebView(String url) {
    return InAppWebView(
      initialUrlRequest: URLRequest(url: WebUri(url)),
      initialOptions: InAppWebViewGroupOptions(
        android: AndroidInAppWebViewOptions(
          useHybridComposition: true,
          cacheMode: AndroidCacheMode.LOAD_CACHE_ELSE_NETWORK,
        ),
        crossPlatform: InAppWebViewOptions(
          javaScriptEnabled: true,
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
      onLoadStop: (controller, url)  {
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
      androidOnPermissionRequest:
          (InAppWebViewController controller, String origin,
          List<String> resources) async {
        return PermissionRequestResponse(
          resources: resources,
          action: PermissionRequestResponseAction.GRANT,
        );
      },
      gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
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
      },
    );
  }
}
