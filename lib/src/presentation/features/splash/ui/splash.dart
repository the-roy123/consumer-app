import 'dart:io';

import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/services/localnotification.dart';
import 'package:dailymoo/src/core/services/pushnotification.dart';
import 'package:dailymoo/src/presentation/features/splash/controller/splash.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import 'widgets/do_not_ask_again_dialog.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () async {
      if (Platform.isAndroid) {
        LocalNotificationService().requestPermission();
        LocalNotificationService().setNotifications();
        PushNotificationService().init();
        if (Platform.isAndroid) {
          FirebaseMessaging.onMessage.listen((event) {
            PushNotificationService().onForeGroundMessage(event.data);
          });
        }
      }
      context.read<SplashController>().getConfig(
        optionalDialog: showOptionalUpdateDialog,
        forceDialog: showCompulsoryUpdateDialog,
      );
      context.read<SplashController>().initValue();
      context.read<SplashController>().getProductData();
      context.read<SplashController>().setIsNewUser(context);
      context.read<SplashController>().sendImei();
    });
  }

  _onUpdateNowClicked() async {
    String url = "https://apps.apple.com/in/app/dailymoo/id1441966280";
    try {
      if (await canLaunch(url)) {
        await launch(url);
      }
    } catch (e) {}
  }

  showOptionalUpdateDialog() async {
    await Get.dialog(
      DoNotAskAgainDialog(
        "Dont Show Update",
        "App Update Available",
        "A newer version of the app is available\n",
        "Update Now",
        "Later",
        _onUpdateNowClicked,
      ),
    );
  }

  showCompulsoryUpdateDialog() async {
    await Get.dialog(
      CupertinoAlertDialog(
        title: Text("App Update Available"),
        content: Text("Please update the app to continue"),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text("Update Now"),
            isDefaultAction: true,
            onPressed: _onUpdateNowClicked,
          ),
        ],
      ),
      barrierDismissible: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Consumer<SplashController>(
          builder: (context, controller, child) => CircularProgressIndicator(
            valueColor: new AlwaysStoppedAnimation<Color>(
              AppColor.primaryColor,
            ),
          ),
        ),
      ),
    );
  }
}
