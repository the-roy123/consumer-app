import 'dart:io';

import 'package:dailymoo/src/core/services/localnotification.dart';
import 'package:dailymoo/src/core/services/toast_services.dart';
import 'package:dailymoo/src/infrastructure/models/popup.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class PushNotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final ToastService _toastService = getIt<ToastService>();

  static Future<dynamic> myBackgroundMessageHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp();
    if (Platform.isIOS)
      Platform.isAndroid
          ? LocalNotificationService().sendAndroidNotification(message.data)
          : LocalNotificationService().sendiOSNotification(message.data);
  }

  onForeGroundMessage(Map<String, dynamic> data) {
    if (Platform.isIOS)
      Platform.isAndroid
          ? LocalNotificationService().sendAndroidNotification(data)
          : LocalNotificationService().sendiOSNotification(data);
    if (data["type"] == "popup") {
      Popup popUp = popupFromJson(data["popup"]);
      _toastService.customNotification(popup: popUp);
    } else if (data.containsKey("path")) {
      LocalNotificationService().onSelectNotification(data["path"]);
    }
  }

  init() async {
    await _firebaseMessaging.requestPermission();
    await _firebaseMessaging.setForegroundNotificationPresentationOptions(
        sound: true);
    await _firebaseMessaging.setAutoInitEnabled(true);
    await _firebaseMessaging.getInitialMessage().then((remoteMessage) {
      if (remoteMessage != null) {
        onForeGroundMessage(remoteMessage.data);
      }
    });
  }
}
