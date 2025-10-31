import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/infrastructure/repositories/profile.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';

class ConfirmController extends BaseController {
  String _message = "";
  String get message => _message;

  updateMsg(String value) {
    _message = value;
    notifyListeners();
  }

  Future<String> deleteAddress({required String adid}) async {
    String _result = "";
    try {
      setAppState(AppState.Busy);
      showLoading();
      var _response =
          await ProfileImplementation().deleteAddress(addressid: adid);
      _response.fold(
        (error) => showToast(error.message),
        (status) => _result = status,
      );
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
    return _result;
  }
}
