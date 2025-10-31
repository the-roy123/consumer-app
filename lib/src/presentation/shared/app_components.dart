import 'package:dailymoo/src/core/services/toast_services.dart';
import 'package:dailymoo/core/di/injection.dart';

class AppComponents {
  static final ToastService _toastService = getIt<ToastService>();

  ///show toast
  ///parameters message (string)
  static void showToast(String msg) {
    _toastService.showToast(message: msg);
  }
}
