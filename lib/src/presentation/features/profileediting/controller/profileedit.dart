import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/infrastructure/repositories/profile.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';

class ProfileEditController extends BaseController {
  Future<bool> editProfile({
    required String name,
    required String email,
    required String dob,
  }) async {
    bool _result = false;
    try {
      var response = await ProfileImplementation().editProfile(
        name: name,
        email: email,
        dob: dob,
      );
      response.fold(
        (error) {
          showToast(error.message);
        },
        (status) => _result = status,
      );
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
    }
    return _result;
  }
}
