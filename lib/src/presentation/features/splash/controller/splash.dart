import 'dart:io';

import 'package:dailymoo/src/infrastructure/repositories/product.dart';
import 'package:dailymoo/src/presentation/features/intro/ui/intro.dart';
import 'package:dailymoo/src/presentation/features/selectcity/ui/select_city.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:get/get.dart';

import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/config.dart';
import 'package:dailymoo/src/infrastructure/repositories/auth.dart';
import 'package:dailymoo/src/infrastructure/repositories/config.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:package_info_plus/package_info_plus.dart';

class SplashController extends BaseController {
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();

  bool _isUserLogin = false;
  bool get isUserLogin => _isUserLogin;

  bool _showUpdates = false;
  bool get showUpdates => _showUpdates;

  initValue() {
    _isUserLogin = false;
    _showUpdates = false;
    notifyListeners();
  }

  Future<void> setIsNewUser(BuildContext context) async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      Either<ApiError, bool> _response = await AuthImplementation().isNewUser();
      _response.fold((error) => showToast(error.message), (status) async {
        if (status) {
          return Get.offAll(() => IntroScreen());
        } else {
          String selectedCity = (await _sharedPreferencesService.getString(
            SpConstants.ADDRESS,
            defaultValue: "",
          ))!;
          if (selectedCity.isEmpty) {
            return Get.offAll(
              () => SelectCityScreen(isQuickLogin: isUserLogin),
            );
          } else {
            await setIsUserLogin();
            return Get.offAll(() => GlobalNavBar(index: 0));
          }
        }
      });
      closeLoading();
      setAppState(AppState.Idle);
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }

  Future<void> setIsUserLogin() async {
    try {
      Either<ApiError, bool> _response = await AuthImplementation()
          .isUserLogin();
      _response.fold(
        (error) => showToast(error.message),
        (status) => _isUserLogin = status,
      );
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
    }
  }

  Future<void> getConfig({
    required dynamic optionalDialog,
    required dynamic forceDialog,
  }) async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      Either<ApiError, ConsumerConfig> _response = await ConfigImplementation()
          .getConfigs();
      _response.fold((error) => debugPrint(error.message), (config) async {
        String? _address = await _sharedPreferencesService.getString(
          SpConstants.ADDRESS,
        );
        if (config.regCutoff!.containsKey(_address)) {
          await _sharedPreferencesService.setString(
            SpConstants.CUTOFF,
            config.regCutoff![_address],
          );
        } else {
          await _sharedPreferencesService.setString(
            SpConstants.CUTOFF,
            config.cutoff!,
          );
        }
        String productVersion = (await _sharedPreferencesService.getString(
          SpConstants.LAST_PRODUCT_UPDATE,
          defaultValue: "",
        ))!;
        if (productVersion != config.productVersion) {
          await _sharedPreferencesService.setString(
            SpConstants.LAST_PRODUCT_UPDATE,
            config.productVersion == null ? "" : config.productVersion!,
          );
          await _sharedPreferencesService.setBool(
            SpConstants.UPDATE_PRODUCT,
            true,
          );
        } else {
          await _sharedPreferencesService.setBool(
            SpConstants.UPDATE_PRODUCT,
            false,
          );
        }
        await _sharedPreferencesService.setString(
          SpConstants.PRODUCT_REFRESH,
          config.productRefresh!,
        );
        //customer care number
        await _sharedPreferencesService.setString(
          SpConstants.CC_NUMBER,
          config.ccnumber!,
        );
        //customer support url
        await _sharedPreferencesService.setString(
          SpConstants.CC_URL,
          config.ccurl!,
        );
        final PackageInfo packageInfo = await PackageInfo.fromPlatform();
        await _sharedPreferencesService.setString(
          SpConstants.APP_VERSION,
          packageInfo.version.replaceAll('.', ''),
        );
        // version
        String? currentVersion = await _sharedPreferencesService.getString(
          SpConstants.APP_VERSION,
          defaultValue: "",
        );
        int iosVersion = int.parse(config.appver!.replaceAll(".", "").trim());
        int androidVersion = int.parse(
          config.androidVer!.replaceAll(".", "").trim(),
        );
        _showUpdates = (await _sharedPreferencesService.getBool(
          SpConstants.DONT_SHOW_UPDATE,
          defaultValue: false,
        ))!;
        if (currentVersion!.isNotEmpty) {
          await checkForUpdate(
            type: config.type,
            iosVersion: iosVersion,
            androidVersion: androidVersion,
            currentVersion: int.tryParse(currentVersion)!,
            optionalDialog: optionalDialog,
            forceDialog: forceDialog,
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

  Future<void> checkForUpdate({
    String? type,
    required int androidVersion,
    required int iosVersion,
    required int currentVersion,
    required dynamic optionalDialog,
    required dynamic forceDialog,
  }) async {
    try {
      if (type != null) {
        if (Platform.isIOS) {
          if (currentVersion < iosVersion) {
            if (type == "immediate") {
              forceDialog();
            } else {
              if (!showUpdates) {
                optionalDialog();
              }
            }
          }
        } else {
          if (currentVersion < androidVersion) {
            AppUpdateInfo info = await InAppUpdate.checkForUpdate();
            if (info.updateAvailability == UpdateAvailability.updateAvailable) {
              if (type == "immediate") {
                if (info.immediateUpdateAllowed) {
                  InAppUpdate.performImmediateUpdate();
                }
              } else {
                if (info.flexibleUpdateAllowed) {
                  InAppUpdate.startFlexibleUpdate().then(
                    (value) => InAppUpdate.completeFlexibleUpdate(),
                  );
                }
              }
            }
          }
        }
      }
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      debugPrint(e.toString());
    }
  }

  Future<void> sendImei() async {
    try {
      Either<ApiError, bool> _response = await AuthImplementation().sendImei();
      _response.fold((error) => null, (status) => null);
    } catch (e, stackTrace) {
      sendBugReport(error: e, stacktrace: stackTrace);
    }
  }

  Future<void> getProductData() async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      Either<ApiError, bool> _response = await AuthImplementation().isNewUser();
      _response.fold((error) => showToast(error.message), (status) async {
        await ProductImplementation().getProductList();
      });
      closeLoading();
      setAppState(AppState.Idle);
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }
}
