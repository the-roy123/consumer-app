import 'dart:ui';

import 'package:dailymoo/src/core/providers/banner.provider.dart';
import 'package:dailymoo/src/core/services/pushnotification.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter/material.dart';
import 'package:catcher_2/catcher_2.dart';
import 'package:provider/provider.dart';
import 'package:dailymoo/src/core/providers/app.provider.dart';
import 'package:dailymoo/src/core/providers/region.provider.dart';
import 'package:dailymoo/firebase_options.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/infrastructure/repositories/localdb.dart';
import 'package:dailymoo/app.dart';

/// Background FCM handler
@pragma('vm:entry-point')
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//     await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//     FirebaseCrashlytics.instance.log("BG Message: ${message.messageId}");
// }

void main() async {
    WidgetsFlutterBinding.ensureInitialized();
    await configureInjection(Env.dev);
    try {
        await LocalDb().initDatabase();
        await initializeDateFormatting();
        await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
        // FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
        // FirebaseMessaging messaging = FirebaseMessaging.instance;
        // NotificationSettings settings = await messaging.requestPermission();

        // if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        //     String? token = await messaging.getToken();
        //     print('FCM token: $token');
        // }
        // FirebaseMessaging.onBackgroundMessage(PushNotificationService.myBackgroundMessageHandler);
        // PlatformDispatcher.instance.onError = (error, stack) {
        //     FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
        //     return true;
        // };  // Catcher2 config
        Catcher2Options debugOptions = Catcher2Options(
            DialogReportMode(),
            [ConsoleHandler()],
        );
        Catcher2Options releaseOptions = Catcher2Options(
            SilentReportMode(),
            [ConsoleHandler()],
        );
        Catcher2(
            rootWidget: MultiProvider(
                providers: [
                    ChangeNotifierProvider(create: (_) => AppProvider()..initApp()),
                    ChangeNotifierProvider(create: (_) => RegionProvider()..initApp()),
                    ChangeNotifierProxyProvider<RegionProvider, BannerProvider>(
                        create: (_) => BannerProvider(),
                        update: (_, regionProvider, bannerProvider) {
                            bannerProvider!.setRegionList(regionProvider.allRegions);
                            if (regionProvider.currentRegionName.isNotEmpty) {
                                bannerProvider.setCurrentBanners(regionProvider.currentRegionName);
                            }
                            return bannerProvider;
                        },
                    ),
                ],
                child: MyApp(),
            ),
            debugConfig: debugOptions,
            releaseConfig: releaseOptions,
        );
    } catch(e, stackTrace) {
        print('%%%%%%%%%%%%%%error=${e}');
        // FirebaseCrashlytics.instance.recordError(e, stackTrace);
        Catcher2.reportCheckedError(e, stackTrace);
    }
}
