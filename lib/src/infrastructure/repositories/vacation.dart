import 'dart:convert';

import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart';

abstract class VacationRepository {
  Future<Either<ApiError, bool>> deleteVacation();
  Future<Either<ApiError, bool>> addVacation(
      {required String startDate, required String endDate});
  Future<Either<ApiError, Map<String, dynamic>>> setVacationDate();
}

class VacationImplementation implements VacationRepository {
  final ApiService _apiService = getIt<ApiService>();
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();

  @override
  
  Future<Either<ApiError, bool>> deleteVacation() async {
    try {
      String? _appVersion = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      String? _accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
      var queryParams = {
        'access_token': _accessToken,
        'fromdate': "",
        'todate': "",
        'v': _appVersion
      };

      Response res =
          await post(Uri.parse(ApiService.SET_VACATION), body: queryParams);
      Map<String, dynamic> _resMap = await json.decode(res.body);

      if (_resMap['ResponseCode'] == 200) {
        // Navigator.pop(context);
        // Navigator.pop(context, {
        //   "vacationfrom": "",
        //   "vacationto": "",
        // });
        return Right(true);
      } else {
        return Right(false);
        //_okayController.error();
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, bool>> addVacation(
      {required String startDate, required String endDate}) async {
    try {
      String? _appVersion = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      String? _accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
      var queryParams = {
        'access_token': _accessToken,
        'v': _appVersion,
        'fromdate': startDate,
        'todate': endDate,
      };
      Response res =
          await post(Uri.parse(ApiService.SET_VACATION), body: queryParams);
      Map<String, dynamic> _resMap = await json.decode(res.body);
      if (_resMap['ResponseCode'] == 200) {
        return const Right(true);
      } else if (_resMap['ResponseCode'] == 401) {
        return Left(
            ApiError(message: _resMap['ResponseMsg'] ?? "Can't Add Vacation"));
      } else {
        return const Right(false);
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }
  // setVacationDate

  @override
  Future<Either<ApiError, Map<String, dynamic>>> setVacationDate() async {
    try {
      String? _accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
      Response res = await post(Uri.parse(ApiService.CHECK_VACATION_DATE),
          headers: {'access_token': _accessToken.toString()});
      Map<String, dynamic> _data = await json.decode(res.body);
      if (_data['ResponseCode'] == 200) {
        return Right(_data);
      } else {
        return Left(ApiError(message: _data['ResponseMsg'] ?? "Unknown error"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something went wrong"));
    }
  }
}
