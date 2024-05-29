import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_webview_pro/webview_flutter.dart';
import 'package:newcairo/helper/logout.dart';
import 'package:newcairo/helper/navigation/push_and_finish.dart';
import 'package:newcairo/helper/url_helper.dart';
import 'package:url_launcher/url_launcher_string.dart';
import '../screen/auth/auth_screen.dart';

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({
    Key? key,
    required this.url,
    this.showAppBar = false,
  }) : super(key: key);

  final String url;
  final bool showAppBar;

  @override
  _WebViewScreenState createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  final Completer<WebViewController> _controller = Completer<WebViewController>();
  late WebViewController controllerGlobal;

  @override
  void initState() {
    log('open webView url: "${widget.url}"');
    super.initState();
    if (Platform.isAndroid) WebView.platform = SurfaceAndroidWebView();
  }

  Future<void> goBack(BuildContext context) async {
    if (await controllerGlobal.canGoBack()) {
      controllerGlobal.goBack();
      debugPrint('>>> goBack webView');
    // } else if (!widget.showAppBar) {
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Do you want to exit?'),
          actions: <Widget>[
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Stay'),
            ),
            ElevatedButton(
              onPressed: () {
                exit(0);
              },
              child: Text('Exit'),
            ),
          ],
        ),
      );
    debugPrint('>>> back form the application in goBack');
    }
  }

  Future<void> _reloadScreen() async {
    await controllerGlobal.reload();
  }

  JavascriptChannel _toasterJavascriptChannel(BuildContext context) {
    return JavascriptChannel(
      name: 'Toaster',
      onMessageReceived: (JavascriptMessage message) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message.message),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _reloadScreen,
      child: PopScope(
        canPop: false,
        onPopInvoked: (didPop) {
          debugPrint('>>> didPop: $didPop');
          if (didPop) return;

          goBack(context);
        },
        child: Scaffold(
          appBar: widget.showAppBar ? AppBar() : null,
          backgroundColor: Theme.of(context).primaryColor,
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      WebView(
                        javascriptMode: JavascriptMode.unrestricted,
                        initialUrl: widget.url,
                        gestureNavigationEnabled: true,
                        onWebViewCreated: (WebViewController webViewController) {
                          _controller.complete(webViewController);
                          _controller.future.then((value) => controllerGlobal = value);
                        },
                        onPageFinished: (url) {
                          debugPrint('- webView url: $url');
                        },
                        javascriptChannels: <JavascriptChannel>[
                          _toasterJavascriptChannel(context),
                        ].toSet(),
                        navigationDelegate: (navigation) {
                          debugPrint('> navigationDelegate: ${navigation.url}');

                          if (navigation.url.contains('clients_login') || navigation.url.contains('clients_logout')) {
                            logout();
                            return NavigationDecision.prevent;
                          } else if (UrlChecker.isWhatsApp(navigation.url)) {
                            final url = UrlHandler.whatsApp(navigation.url);
                            debugPrint('open whatsApp: "$url"');
                            launchUrlString(url);
                            return NavigationDecision.prevent;
                          } else if (UrlChecker.isTelephone(navigation.url)) {
                            launchUrlString(UrlHandler.telephone(navigation.url));
                            return NavigationDecision.prevent;
                          } else if (UrlChecker.isOtherDirectAppLink(navigation.url)) {
                            launchUrlString(
                              navigation.url,
                              mode: LaunchMode.externalNonBrowserApplication,
                            );
                            return NavigationDecision.prevent;
                          }

                          return NavigationDecision.navigate;
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
