// ignore_for_file: prefer_final_fields, prefer_const_constructors, sized_box_for_whitespace, use_key_in_widget_constructors, avoid_print, curly_braces_in_flow_control_structures
import 'dart:async';
import 'dart:developer';
import 'package:newcairo/localization/language_constrants.dart';
import 'package:newcairo/provider/auth_provider.dart';
import 'package:newcairo/util/app_constants.dart';
import 'package:newcairo/util/images.dart';
import 'package:newcairo/util/responsive.dart';
import 'package:newcairo/view/screen/auth/auth_screen.dart';
import 'package:newcairo/view/screen/home/home_screen.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../activity_screen.dart';
import '../../../provider/splash_provider.dart';
import '../../baseWidget/no_internet_screen.dart';
import '../../baseWidget/web_view_screen.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = "SplashScreen";

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  GlobalKey<ScaffoldMessengerState> _globalKey = GlobalKey();
  late StreamSubscription<List<ConnectivityResult>> _onConnectivityChanged;

  @override
  void initState() {
    super.initState();
    debugPrint('> splash initState');

    bool _firstTime = true;
    _onConnectivityChanged = Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> result) {
      if (!_firstTime) {
        final isNotConnected = !result.contains(ConnectivityResult.wifi) && !result.contains(ConnectivityResult.mobile);
        isNotConnected ? SizedBox() : ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          backgroundColor: isNotConnected ? Colors.red : Colors.green,
          duration: Duration(seconds: isNotConnected ? 6000 : 3),
          content: Text(
            isNotConnected ? getTranslated('no_connection', context) : getTranslated('connected', context),
            textAlign: TextAlign.center,
          ),
        ));
      }
      _firstTime = false;
    });
  }

  @override
  void dispose() {
    super.dispose();
    _onConnectivityChanged.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _globalKey,
      body: Provider.of<SplashProvider>(context).hasConnection
          ? Container(
              width: double.infinity,
              height: double.infinity,
              child: Consumer<AuthProvider>(
                builder: (context, authProvider, child) {
                  if (authProvider.isFinishedShowWebView) {
                    _route();
                  }
                  return child!;
                },
                child: Center(
                  child: SizedBox(
                    width: 120,
                    child: Image.asset(
                      Images.logo,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            )
          : NoInternetOrDataScreen(isNoInternet: true, child: SplashScreen()),
    );
  }

  void _route() {
    Provider.of<SplashProvider>(context, listen: false).initSharedPrefData();
    Timer(
      Duration(seconds: 1),
      () async {
        debugPrint('> Route');
        if (!mounted) return;
        if (Provider.of<AuthProvider>(context, listen: false).isLoggedIn()) {
          await Provider.of<AuthProvider>(context, listen: false).getUser();
          await Provider.of<AuthProvider>(context, listen: false).getToken();
          var token = Provider.of<AuthProvider>(context, listen: false).token;
          log('token: $token');
          final isShowWebView = Provider.of<AuthProvider>(context, listen: false).isShowWebView;

          if (!mounted) return;

          if (isShowWebView) {
            final url = '${AppConstants.WEBVIEW_WITH_TOKEN_URL}/$token';
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => WebViewScreen(url: url)),
            );
          } else {
            isGuest = false;
            Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => MainPage()),
            );
          }
        }
        else if (Provider.of<SplashProvider>(context, listen: false).showIntro()!) {
          Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (BuildContext context) => AuthScreen()));
        } else {
          Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => AuthScreen()), (route) => false);
        }
      },
    );
  }
}
