import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';

class IntroController extends BaseController {
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();
  Future<void> checkUserStatus() async {
    try {
      await _sharedPreferencesService.setBool(
          SpConstants.NEW_INTRO_USER, false);
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
    }
  }

  Future<void> saveUsersNewVisit() async {
    try {
      await _sharedPreferencesService.setBool(SpConstants.NEW_INTRO_USER, true);
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
    }
  }
}
