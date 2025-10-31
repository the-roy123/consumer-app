import 'package:bot_toast/bot_toast.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/notification_popup.dart';
import 'package:dailymoo/src/infrastructure/models/popup.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@injectable
class ToastService {
  void showToast({
    @required String? message,
    Color color = Colors.black87,
    int duration = 5,
  }) {
    BotToast.showText(
      text: message!,
      contentColor: color,
      onlyOne: false,
      contentPadding: EdgeInsets.only(left: 18, right: 18, top: 12, bottom: 12),
      borderRadius: BorderRadius.all(
        Radius.circular(36),
      ),
      duration: Duration(seconds: duration),
    );
  }

  void showLoading() {
    //BotToast.showLoading();
    BotToast.showCustomLoading(
      backgroundColor: Colors.white.withOpacity(0.4),
      toastBuilder: (content) => CircularProgressIndicator(
        valueColor: new AlwaysStoppedAnimation<Color>(AppColor.primaryColor),
      ),
    );
  }

  void closeAllLoading() {
    BotToast.closeAllLoading();
  }

  void customNotification({Popup? popup}) {
    BotToast.showWidget(
        toastBuilder: (_) => NotificationPopUp(
              popup: popup!,
            ));
  }
}
