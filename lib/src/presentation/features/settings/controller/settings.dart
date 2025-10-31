import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';

class SettingsController extends BaseController {
  final SharedPreferencesService _preferencesService =
      getIt<SharedPreferencesService>();

  bool _isVerified = false;
  bool get isVerified => _isVerified;

  initValue() {
    _isVerified = false;
    notifyListeners();
  }

  Future<void> getInfo() async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      _isVerified = (await _preferencesService.getBool(SpConstants.IS_VERIFIED,
          defaultValue: false))!;
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }
}
