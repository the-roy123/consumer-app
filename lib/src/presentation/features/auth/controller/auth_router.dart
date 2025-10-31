import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';

import 'package:dailymoo/core/di/injection.dart';

class AuthRouterController extends BaseController {
  final SharedPreferencesService _preferencesService =
      getIt<SharedPreferencesService>();

  String _accessToken = "";
  String get accessToken => _accessToken;
  String _tempAccessToken = "";
  String get tempAccessToken => _tempAccessToken;
  String _refcode = "";
  String get refcode => _refcode;
  String _refname = "";
  String get refname => _refname;

  Future<void> getPref() async {
    _accessToken = (await _preferencesService
        .getString(SpConstants.ACCESS_TOKEN, defaultValue: ""))!;
    _tempAccessToken = (await _preferencesService
        .getString(SpConstants.TEMP_ACCESS_TOKEN, defaultValue: ""))!;
    _refcode = (await _preferencesService.getString(SpConstants.REFERAL_CODE,
        defaultValue: ""))!;
    _refname = (await _preferencesService.getString(SpConstants.REFERAL_NAME,
        defaultValue: ""))!;
  }
}
