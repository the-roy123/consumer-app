// import 'package:clevertap_plugin/clevertap_plugin.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/customer_profile.dart';
import 'package:dailymoo/src/infrastructure/repositories/auth.dart';
import 'package:dailymoo/src/infrastructure/repositories/profile.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_branch_sdk/flutter_branch_sdk.dart';

class ProfileSettingController extends BaseController {
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();
  CustomerProfile _profile = new CustomerProfile();
  CustomerProfile get profile => _profile;

  String _accessToken = "";
  String get accessToken => _accessToken;

  String _tempAccessToken = "";
  String get tempAccessToken => _tempAccessToken;

  String _contactNumbar = "";
  String get contactNumbar => _contactNumbar;

  String? _refcode = '';
  String? get refcode => _refcode;

  String? _refname = '';
  String? get refname => _refname;

  String _appVersion = '';
  String get appVersion => _appVersion;
  initValue() {
    _accessToken = "";
    _tempAccessToken = "";
    _contactNumbar = "";
    _refcode = '';
    _refname = '';
    notifyListeners();
  }

  updateVacation(String vacationfrom, String vacationto) {
    _profile.profile!.vacationfrom = vacationfrom;
    _profile.profile!.vacationto = vacationto;
    notifyListeners();
  }

  Future<void> getReferrealDetails() async {
    _refcode = await _sharedPreferencesService.getString(
      SpConstants.REFERAL_CODE,
    );
    _refname = await _sharedPreferencesService.getString(
      SpConstants.REFERAL_NAME,
    );
    notifyListeners();
  }

  Future<void> getProfileData() async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      _appVersion = AppConstants.getAppVersion();
      //  (await PackageInfo.fromPlatform()).version;
      _accessToken = (await _sharedPreferencesService.getString(
        SpConstants.ACCESS_TOKEN,
        defaultValue: "",
      ))!;
      _tempAccessToken = (await _sharedPreferencesService.getString(
        SpConstants.TEMP_ACCESS_TOKEN,
        defaultValue: "",
      ))!;
      _contactNumbar = (await _sharedPreferencesService.getString(
        SpConstants.CONTACT_NUMBER,
        defaultValue: "",
      ))!;
      // var cutoff =
      //     await _sharedPreferencesService.getString(SpConstants.CUTOFF);
      // print("cutt off $cutoff");

      Either<ApiError, CustomerProfile> _profileResponse =
          await ProfileImplementation().getProfile();
      _profileResponse.fold((error) => print(error.message), (profile) async {
        _profile = profile;
        Map<String, dynamic> profileMap = {
          "Name": "${_profile.profile?.name}",
          "Identity": "${_profile.profile?.id}",
          "Phone": "${_profile.profile?.cno}",
          "Email": "${_profile.profile?.email}",
          "Location": "${_profile.profile?.region}",
        };
        if (_profile.profile?.dob != null) {
          profileMap["DOB"] = "${DateTime.parse(_profile.profile!.dob!)}";
        }
        FlutterBranchSdk.init();
        await Future.delayed(const Duration(milliseconds: 300));
        FlutterBranchSdk.setIdentity(_profile.profile!.id!);
        // CleverTapPlugin.profileSet(profileMap);
        double lat = (_profile.profile?.latitude != null)
            ? double.parse(_profile.profile!.latitude!)
            : 0;
        double lng = (_profile.profile?.longitude != null)
            ? double.parse(_profile.profile!.longitude!)
            : 0;
        // CleverTapPlugin.setLocation(lat, lng);
        // CleverTapPlugin.enablePersonalization();
        await _sharedPreferencesService.setString(
          SpConstants.NAME,
          _profile.profile?.name ?? "Guest",
        );
      });
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }

  Future<bool> signOut() async {
    bool _result = false;
    try {
      setAppState(AppState.Busy);
      showLoading();
      Either<ApiError, bool> _response = await AuthImplementation().logout();
      _response.fold((l) => showToast(l.message), (r) => _result = r);
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
    return _result;
  }

  Future<void> resetValues() async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      await _sharedPreferencesService.setString(SpConstants.ACCESS_TOKEN, "");
      await _sharedPreferencesService.setString(
        SpConstants.TEMP_ACCESS_TOKEN,
        "",
      );
      await _sharedPreferencesService.setString(SpConstants.CONTACT_NUMBER, "");
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }
}
