import 'package:dailymoo/src/core/services/Http.service.dart';
import 'package:dailymoo/src/presentation/features/register/ui/register_screen.dart';
import 'package:dailymoo/src/presentation/shared/appnavigator.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';
import 'package:get/get.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sms_autofill/sms_autofill.dart';

import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/repositories/auth.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';

import 'package:dailymoo/core/di/injection.dart';

class OtpController extends BaseController {
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();

  String? _signature = "";
  String? get signature => _signature;

  String? _refcode = '';
  String? get refcode => _refcode;

  String? _refname = '';
  String? get refname => _refname;

  initValue() {
    _signature = "";
    _refcode = '';
    _refname = '';
    notifyListeners();
  }

  Future<void> listenCode() async {
    await SmsAutoFill().listenForCode;
    _signature = await SmsAutoFill().getAppSignature;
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

  Future<void> getOTP({
    required String cno,
    required String action,
    required String attempt,
    required String countryCode,
  }) async {
    try {
      setAppState(AppState.Busy);
      //showLoading();
      String number;
      if (cno.length > 10) {
        number = cno.substring(3);
      } else {
        number = cno;
      }
      Either<ApiError, dynamic> _response = await AuthImplementation().sendOTP(
        cno: number,
        action: action,
        signature: _signature,
        attempt: attempt,
        countryCode: countryCode,
      );
      _response.fold((error) => showToast(error.message), (status) {
        showToast("OTP sent");
      });
      setAppState(AppState.Idle);
      //closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      //closeLoading();
    }
  }

  Future<String> verifyOTP({required String phone, required String otp}) async {
    String result = "";
    try {
      setAppState(AppState.Busy);
      //showLoading();
      String number;
      if (phone.length > 10) {
        number = phone.substring(3);
      } else {
        number = phone;
      }
      Either<ApiError, String> _response = await AuthImplementation().verifyOTP(
        phone: number,
        code: otp,
      );
      _response.fold(
        (error) => showToast(error.message),
        (status) => result = status,
      );
      setAppState(AppState.Idle);
      //closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      //closeLoading();
    }
    return result;
  }

  Future<void> prefCheck({
    required String phone,
    required BuildContext context,
    required String path,
    required dynamic args,
  }) async {
    SharedPreferencesService pref = getIt<SharedPreferencesService>();
    try {
      setAppState(AppState.Busy);
      showLoading();
      String number;
      if (phone.length > 10) {
        number = phone.substring(3);
      } else {
        number = phone;
      }

      var response = await AuthImplementation().prefCheck(
        phone: phone,
        context: context,
      );
      response.fold((error) => debugPrint(error.message), (result) async {
        if (result) {
          Map<String, dynamic> permission = {"action": true};
          try {
            final http = HttpService();
            permission = await http.getPermission();
          } catch (_) {}
          if (permission['active_region_id'] != null) {
            await pref.setString(
              SpConstants.ADDRESS,
              permission['active_region_name'],
            );
            await pref.setString(
              SpConstants.ADDRESS_ID,
              permission['active_region_id'],
            );
          }
          if (path.isEmpty) {
            return Get.to(() => GlobalNavBar(index: 0));
          } else {
            return Get.to(() => AppNavigator(url: path, args: args));
          }
        } else {
          return Get.to(
            () => RegisterScreen(
              path: path,
              args: args,
              refname: refname,
              refcode: refcode,
            ),
          );
        }
      });
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }
}
