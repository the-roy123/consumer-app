import 'dart:io';

import 'package:bot_toast/bot_toast.dart';
import 'package:catcher_2/catcher_2.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_providers.dart';
import 'package:dailymoo/src/core/services/branch_service.dart';
import 'package:dailymoo/src/presentation/features/splash/ui/splash.dart';
import 'package:dailymoo/src/presentation/features/subscription/ui/widgets/timealert.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';
import 'package:device_info_plus/device_info_plus.dart';
// import 'package:clevertap_plugin/clevertap_plugin.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ntp/ntp.dart';
import 'package:provider/provider.dart';

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  DateTime _exactDate = new DateTime.now();
  DateTime get exactDate => _exactDate;
  bool? _isTimeValid;
  final botToastBuilder = BotToastInit();

  @override
  void initState() {
    super.initState();
  print('%%%%%%%%%%%%My App called');
    _checkTimeAndInit();
    WidgetsBinding.instance.addObserver(this);
    initiateCrashlystics();
    initPlatformState();
    BranchServices().init();
    // CleverTapPlugin.setDebugLevel(1);
    // CleverTapPlugin.createNotificationChannel(
    //     "fluttertest", "Flutter Test", "Flutter Test", 3, true);
    // if (Platform.isIOS) {
    //   CleverTapPlugin.registerForPush();
    // }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkTimeAndInit();
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    if (Platform.isIOS) {
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light.copyWith(
        statusBarBrightness: Brightness.light,
      ));
    }
    if (_isTimeValid == null) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      );
    }
    if (!_isTimeValid!) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: TimeAlertBlock(),
      );
    }
    return MultiProvider(
      providers: providers,
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        defaultTransition: Transition.cupertino,
        theme: ThemeData(
          textTheme: GoogleFonts.poppinsTextTheme(textTheme),
          pageTransitionsTheme: PageTransitionsTheme(builders: {
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
            TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          }),
          colorScheme: ColorScheme.fromSwatch(
                  primarySwatch: Colors.lightGreen,
                  backgroundColor: AppColor.backgroudColor)
              .copyWith(secondary: Colors.grey),
          scaffoldBackgroundColor: Colors.white,
          dialogTheme: DialogThemeData(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
        ),

        navigatorKey: Catcher2.navigatorKey,
        //home: SplashScreen(),
        initialRoute: "/",
        unknownRoute: GetPage(
          name: "/unknown",
          page: () => GlobalNavBar(
            index: 0,
          ),
        ),

        getPages: [
          GetPage(name: "/", page: () => SplashScreen()),
        ],
        navigatorObservers: <NavigatorObserver>[
          BotToastNavigatorObserver(),
        ],
        builder: (context, child) {
          child = botToastBuilder(context, child);
          return child;
        },
      ),
    );
  }

  void initiateCrashlystics() async {
    // await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
    // // Function originalOnError = FlutterError.onError;
    // FlutterError.onError = (FlutterErrorDetails errorDetails) async {
    //   await FirebaseCrashlytics.instance.recordFlutterError(errorDetails);
    // };
  }

  Future<void> initPlatformState() async {
    if (!mounted) return;
  }

  Future<void> _checkTimeAndInit() async {
    bool isValid = await checktime();
    setState(() {
      _isTimeValid = isValid;
    });
  }

  Future<bool> checktime() async {
    try {
      if (Platform.isIOS) {
        final deviceInfo = DeviceInfoPlugin();
        final iosInfo = await deviceInfo.iosInfo;

        if (!iosInfo.isPhysicalDevice) {
          return true;
        }
      }
      final DateTime nowTime = await NTP.now(timeout: Duration(seconds: 10));
      final DateTime deviceTime = DateTime.now();
      print('nowTime     : $nowTime');
      print('deviceTime  : $deviceTime');
      if (nowTime.year != deviceTime.year ||
          nowTime.month != deviceTime.month ||
          nowTime.day != deviceTime.day) {
        return false;
      }
      final int drift = nowTime.difference(deviceTime).inMinutes.abs();
      if (drift > 10) {
        return false;
      }
      return true;
    } catch (e) {
      print('NTP error: $e');
      return true;
    }
  }
}
