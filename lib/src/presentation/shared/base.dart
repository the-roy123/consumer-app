import 'package:catcher_2/catcher_2.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/toast_services.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:flutter/foundation.dart';

class BaseController extends ChangeNotifier {
  final ToastService _toastService = getIt<ToastService>();

  AppState _appSate = AppState.Idle;
  AppState get appState => _appSate;

  void setAppState(AppState state) {
    _appSate = state;
    notifyListeners();
  }

  void showLoading() {
    _toastService.showLoading();
  }

  void closeLoading() {
    _toastService.closeAllLoading();
  }

  void showToast(String msg, {int? duration}) {
    _toastService.showToast(message: msg, duration: duration ?? 2);
  }

  void sendBugReport({
    dynamic error,
    dynamic stacktrace,
  }) {
    Catcher2.reportCheckedError(error, stacktrace);
  }
}
