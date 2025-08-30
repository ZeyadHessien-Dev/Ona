import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:newcairo/di_container.dart';
import 'package:newcairo/helper/custom_delegate.dart';
import 'package:newcairo/localization/app_localization.dart';
import 'package:newcairo/provider/area_provider.dart';
import 'package:newcairo/provider/auth_provider.dart';
import 'package:newcairo/provider/localization_provider.dart';
import 'package:newcairo/provider/product_provider.dart';
import 'package:newcairo/provider/splash_provider.dart';
import 'package:newcairo/provider/theme_provider.dart';
import 'package:newcairo/services/navigation_services.dart';
import 'package:newcairo/theme/dark_theme.dart';
import 'package:newcairo/theme/light_theme.dart';
import 'package:newcairo/util/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'di_container.dart' as di;
import './util/router.dart' as router;
import 'notification/firebase_api.dart';
import 'notification/my_notification.dart';
import 'view/screen/splash/splash_screen.dart';

Future<void> _initNotifications() async {
  NotificationSettings settings =
  await FirebaseMessaging.instance.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
    debugPrint("APNS Token: $apnsToken");
    String? fcmToken = await FirebaseMessaging.instance.getToken();
    debugPrint("FCM Token: $fcmToken");
    await FirebaseMessaging.instance.subscribeToTopic("general");
  } else {
    debugPrint("User declined or has not accepted permission");
  }
}


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await di.init();
  await FirebaseApi().requestAndGetToken();
  final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  await MyNotification.initialize(flutterLocalNotificationsPlugin);
  FirebaseMessaging.onBackgroundMessage(myBackgroundMessageHandler);
  // final token = await FirebaseMessaging.instance.getToken();
  _initNotifications();

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => di.sl<LocalizationProvider>()),
      ChangeNotifierProvider(create: (context) => di.sl<ThemeProvider>()),
      ChangeNotifierProvider(create: (context) => di.sl<AuthProvider>()..initShowWebView(), lazy: false,),
      ChangeNotifierProvider(create: (context) => di.sl<SplashProvider>()),
      ChangeNotifierProvider(create: (context) => di.sl<ProductProvider>()),
      ChangeNotifierProvider(create: (context) => di.sl<AreaProvider>()),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Locale> locals = AppConstants.languages.map((e) => Locale(e.languageCode, e.countryCode)).toList();

    return MaterialApp(
      title: AppConstants.APP_NAME,
      navigatorKey: locator<NavigationServices>().navigatorKey,
      onGenerateRoute: router.generateRoute,
      debugShowCheckedModeBanner: false,
      theme: Provider.of<ThemeProvider>(context).darkTheme ? dark : light,
      locale: Provider.of<LocalizationProvider>(context).locale,

      localizationsDelegates: [
        AppLocalization.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        FallbackLocalizationDelegate(),
      ],

      supportedLocales: AppConstants.languages2,

      localeResolutionCallback: (deviceLocale, supportedLocales) {
        if (deviceLocale != null) {
          for (var locale in supportedLocales) {
            if (locale.languageCode == deviceLocale.languageCode) {
              return locale;
            }
          }
        }
        return const Locale('en', 'US');
      },

      // supportedLocales: const [
      //   Locale('en'), // English
      //   Locale('ar'), // Arabic
      // ],
      // locale: const Locale('en'),
      // localeResolutionCallback: (deviceLocale, supportedLocales) {
      //   if (deviceLocale != null) {
      //     for (var locale in supportedLocales) {
      //       if (locale.languageCode == deviceLocale.languageCode) {
      //         return locale;
      //       }
      //     }
      //   }
      //   return const Locale('en');
      // },
      home: SplashScreen(),
    );
  }
}
