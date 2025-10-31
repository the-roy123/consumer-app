import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart';

import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/modify_subscription.dart';
import 'package:dailymoo/core/di/injection.dart';

abstract class SubscriptionRepository {
  Future<Either<ApiError, ModifySubscription>> getModifyDetails(
      {String pid, String sid});
  Future<Either<ApiError, bool>> deleteSub({required String id});
  Future<Either<ApiError, Map<String, dynamic>>> modifySub(
      {required Map<String, dynamic> queryParams});
  Future<Either<ApiError, Map<String, dynamic>>> placeSub(
      {required Map<String, dynamic> queryParams});
  Future<Either<ApiError, bool>> updateSubStatus(
      {required String pid, required String sid, required bool isPaused});
  Future<Either<ApiError, Map<String, dynamic>>> updateWeeklySubs(
      {required Map<String, dynamic> queryParams});
}

class SubscriptionImplementation implements SubscriptionRepository {
  final ApiService _apiService = getIt<ApiService>();
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();

  @override
  Future<Either<ApiError, ModifySubscription>> getModifyDetails(
      {String? pid, String? sid}) async {
    try {
      String? _accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: '');
      String? _version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      var queryParams = {
        'access_token': _accessToken,
        'pid': pid,
        'sid': sid,
        'v': _version
      };
      var response = await (await _apiService.getDioClient()).get(
        ApiService.MODIFY_SUB_DETAIL,
        queryParameters: queryParams,
      );
      Map<String, dynamic> _responseMap = json.decode(response.data);
      if (_responseMap["ResponseCode"] == 200) {
        return Right(ModifySubscription.fromJson(_responseMap["response"]));
      } else {
        return Left(ApiError(message: "Can't get detail response"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, bool>> deleteSub({required String id}) async {
    try {
      String? _accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: '');
      String? _version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      var queryParams = {
        'access_token': '$_accessToken',
        'sid': '$id',
        'v': _version,
      };
      Response response = await post(
        Uri.parse(ApiService.DELETE_SUB),
        body: queryParams,
      );
      Map<String, dynamic> _resMap = await json.decode(response.body);

      if (_resMap['ResponseCode'] == 200) {
        return Right(true);
      } else {
        return Right(false);
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, bool>> updateSubStatus(
      {required String pid,
      required String sid,
      required bool isPaused}) async {
    try {
      String? _accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: '');
      String? _version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      var queryParams = {
        'access_token': '$_accessToken',
        'v': _version,
        'pid': '$pid',
        'sid': '$sid',
      };
      Response response = await post(
        Uri.parse(isPaused ? ApiService.RESUME_SUB : ApiService.PAUSE_SUB),
        body: queryParams,
      );
      Map<String, dynamic> _resMap = await json.decode(response.body);

      if (_resMap['ResponseCode'] == 200) {
        return Right(true);
      } else {
        return Right(false);
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, Map<String, dynamic>>> modifySub(
      {required Map<String, dynamic> queryParams}) async {
    try {
      String? _version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      queryParams['v'] = _version;
      var params = json.encode(queryParams);
      Response res = await post(Uri.parse(ApiService.MODIFY_SUB), body: params);
      Map<String, dynamic> _resMap = await json.decode(res.body);
      return Right(_resMap);
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, Map<String, dynamic>>> placeSub(
      {required Map<String, dynamic> queryParams}) async {
    try {
      String? _version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      queryParams['v'] = _version;
      print(queryParams);
      var params = json.encode(queryParams);
      Response res =
          await post(Uri.parse(ApiService.PLACE_SUB), body: params, headers: {
        'APPVERSION': _version ?? '',
      });
      Map<String, dynamic> _resMap = await json.decode(res.body);
      return Right(_resMap);
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, Map<String, dynamic>>> updateWeeklySubs(
      {required Map<String, dynamic> queryParams}) async {
    try {
      Response res =
          await post(Uri.parse(ApiService.SUB_UPDATE), body: queryParams);
      Map<String, dynamic> _resMap = await json.decode(res.body);
      return Right(_resMap);
    } catch (e, stackTrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stackTrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }
}
