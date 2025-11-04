import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/repositories/config.dart';
import 'package:dailymoo/src/infrastructure/repositories/product.dart';
import 'package:dailymoo/src/infrastructure/repositories/profile.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';

class SelectCityController extends BaseController {
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();

  List<Map<String, dynamic>> _cities = [];
  List<Map<String, dynamic>> get cities => _cities;

  final SharedPreferencesService _preferencesService =
      getIt<SharedPreferencesService>();

  Future<void> getConfig() async {
    try {
      var _response = await ConfigImplementation().getConfigs();
      _response.fold(
        (error) => debugPrint(error.message),
        (config) async {
          String? _address =
              await _sharedPreferencesService.getString(SpConstants.ADDRESS);
          if (config.regCutoff!.containsKey(_address)) {
            await _sharedPreferencesService.setString(
                SpConstants.CUTOFF, config.regCutoff![_address]);
          } else {
            await _sharedPreferencesService.setString(
                SpConstants.CUTOFF, config.cutoff!);
          }
          String productVersion = (await _sharedPreferencesService
              .getString(SpConstants.LAST_PRODUCT_UPDATE, defaultValue: ""))!;
          if (productVersion != config.productVersion) {
            await _sharedPreferencesService.setString(
                SpConstants.LAST_PRODUCT_UPDATE,
                config.productVersion == null ? "" : config.productVersion!);
            await _sharedPreferencesService.setBool(
                SpConstants.UPDATE_PRODUCT, true);
          } else {
            await _sharedPreferencesService.setBool(
                SpConstants.UPDATE_PRODUCT, false);
          }
          await _sharedPreferencesService.setString(
              SpConstants.PRODUCT_REFRESH, config.productRefresh!);
          //customer care number
          await _sharedPreferencesService.setString(
              SpConstants.CC_NUMBER, config.ccnumber!);
          //customer support url
          await _sharedPreferencesService.setString(
              SpConstants.CC_URL, config.ccurl!);
        },
      );
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
    }
  }

  // Future<void> setAddress(String cityName, String cityId) async {
  //   try {
  //     showLoading();
  //     await _preferencesService.setString(SpConstants.ADDRESS, cityName);
  //     await _preferencesService.setString(SpConstants.ADDRESS_ID, cityId);
  //     await _preferencesService.setBool(SpConstants.NEW_INTRO_USER, false);
  //     await getConfig();
  //     await getProducts();
  //     closeLoading();
  //   } catch (e) {
  //     print(e);
  //     closeLoading();
  //     // sendBugReport(error: e, stackTree: stacktrace);
  //   }
  // }

  Future<void> getProducts() async {
    try {
      await ProductImplementation().getProductList();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }

  // Future<void> getLocation() async {
  //   // String? _region =
  //   // await _sharedPreferencesService.getString(SpConstants.ADDRESS);
  //   // setAppState(AppState.Busy);
  //   // _cities.clear();
  //   // showLoading();
  //   // try {
  //   //   Either<ApiError, List<Map<String, dynamic>>> _citiesResponse =
  //   //       await ProfileImplementation().getRegionsWithId();
  //   //   _citiesResponse.fold((error) => showToast(error.message), (cities) {
  //   //     _cities = cities;
  //   //   });
  //   //   setAppState(AppState.Idle);
  //   //   closeLoading();
  //   // } catch (e, stacktrace) {
  //   //   sendBugReport(error: e, stacktrace: stacktrace);
  //   //   setAppState(AppState.Idle);
  //   //   closeLoading();
  //   // }
  // }

  // Future<void> getProductData() async {
  //   try {
  //     Either<ApiError, ProductCategory> response =

  //     response.fold(
  //       (error) => showToast(error.message),
  //       (products) {},
  //     );
  //   } on Exception catch (e, stackTrace) {
  //     sendBugReport(error: e, stackTree: stackTrace);
  //   }
  // }
}
