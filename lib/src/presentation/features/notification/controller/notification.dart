import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/notifications.dart';
import 'package:dailymoo/src/infrastructure/repositories/notification.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';

class NotificationControlletr extends BaseController {
  Notifications _notifications = new Notifications(notifications: []);
  Notifications get notifications => _notifications;

  initValue() {
    _notifications = new Notifications(notifications: []);
    notifyListeners();
  }

  Future<void> getNotification() async {
    try {
      setAppState(AppState.Busy);
      //showLoading();
      Either<ApiError, Notifications> _response =
          await NotificationImplementation().getNotification();
      _response.fold(
        (error) => debugPrint(error.message),
        (notification) {
          _notifications = notification;
        },
      );
      setAppState(AppState.Idle);
      //closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      //closeLoading();
    }
  }
}
