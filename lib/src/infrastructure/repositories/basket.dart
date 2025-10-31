import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/checkbasket.dart';
import 'package:dailymoo/core/di/injection.dart';

abstract class BasketRepository {
  Future<Either<ApiError, CheckBasket>> getBasket(
      {required List<String?> pids});
  Future<Either<ApiError, Map<String, dynamic>>> placeBasket(
      {required Map<String, dynamic> params});
}

class BasketImplementation implements BasketRepository {
  final ApiService _apiService = getIt<ApiService>();
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();
  @override
  Future<Either<ApiError, CheckBasket>> getBasket(
      {required List<String?> pids}) async {
    try {
      String? _appVersion = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      String? _accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
      if (_appVersion!.isNotEmpty) {
        var queryParams = {
          'access_token': _accessToken,
          'pid': pids,
          'v': _appVersion
        };
        var params = json.encode(queryParams);
        final response =
            await http.post(Uri.parse(ApiService.CHECK_BASKET), body: params);
        final String responseString = response.body;
        Map<String, dynamic> _responseMap = json.decode(responseString);
        if (_responseMap["ResponseCode"] == 200) {
          return Right(CheckBasket.fromJson(_responseMap["response"]));
        } else {
          return Left(ApiError(message: response.body));
        }
      } else {
        return Left(ApiError(message: "No access token"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, Map<String, dynamic>>> placeBasket(
      {required Map<String, dynamic> params}) async {
    try {
      var queryParams = json.encode(params);
      final response = await http.post(Uri.parse(ApiService.CHECK_BASKET),
          body: queryParams);
      Map<String, dynamic> _resMap = json.decode(response.body);
      return Right(_resMap);
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }
}
