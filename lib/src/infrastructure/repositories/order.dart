import 'dart:convert';

import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/currentsubmodel.dart';
import 'package:dailymoo/src/infrastructure/models/customer_order.dart';
import 'package:dailymoo/src/infrastructure/models/weekly_subscription.dart';
import 'package:dailymoo/src/infrastructure/repositories/auth.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart' as getx;
import 'package:http/http.dart';

abstract class OrderRepository {
  Future<Either<ApiError, SubscriptionWeekly>> getWeeklySubScription(
    BuildContext context, {
    required String limit,
  });
  Future<Either<ApiError, CurrentSubscriptionModel>> getCurrentOrders();
  Future<Either<ApiError, bool>> deleteVacation();
  Future<Either<ApiError, ConusmerOrders>> getOrders({required String limit});
}

class OrderImplementation implements OrderRepository {
  final ApiService _apiService = getIt<ApiService>();
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();
  @override
  Future<Either<ApiError, SubscriptionWeekly>> getWeeklySubScription(
    BuildContext context, {
    required String limit,
  }) async {
    try {
      String? accessToken = await _sharedPreferencesService.getString(
        SpConstants.ACCESS_TOKEN,
        defaultValue: "",
      );
      String? version = await _sharedPreferencesService.getString(
        SpConstants.APP_VERSION,
        defaultValue: "",
      );
      if (accessToken!.isNotEmpty) {
        var queryParams = {
          'access_token': accessToken,
          'limit': limit,
          'v': version,
        };
        var response = await (await _apiService.getDioClient()).get(
          ApiService.WEEKLY_SUBS,
          queryParameters: queryParams,
        );
        var responseMap = json.decode(response.data);
        if (responseMap["ResponseCode"] == 200) {
          return Right(SubscriptionWeekly.fromJson(responseMap["response"]));
        } else {
          String errorMsg = "";
          if (responseMap["ResponseMsg"] == "Invalid Token") {
            errorMsg = response.data;
            await AuthImplementation().logout().then((value) {
              value.fold((l) => null, (r) {
                if (r) {
                  getx.Get.to(
                    () => GlobalNavBar(selectedLocation: "", index: 0),
                  );
                }
              });
            });
          }
          return Left(ApiError(message: errorMsg));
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
  Future<Either<ApiError, CurrentSubscriptionModel>> getCurrentOrders() async {
    try {
      String? _accessToken = await _sharedPreferencesService.getString(
        SpConstants.ACCESS_TOKEN,
        defaultValue: '',
      );
      String? _version = await _sharedPreferencesService.getString(
        SpConstants.APP_VERSION,
        defaultValue: "",
      );
      if (_accessToken!.isNotEmpty) {
        var queryParams = {'access_token': _accessToken, 'v': _version};
        var response = await (await _apiService.getDioClient()).get(
          ApiService.CURRENT_URI,
          queryParameters: queryParams,
        );
        Map<String, dynamic> _responseMap = json.decode(response.data);
        if (_responseMap["ResponseCode"] == 200) {
          return Right(
            CurrentSubscriptionModel.fromJson(_responseMap["response"]),
          );
        } else {
          return Left(ApiError(message: "Can't get subscriptions"));
        }
      }
      {
        return Left(ApiError(message: "Invalid Access token"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, bool>> deleteVacation() async {
    try {
      String? _appVersion = await _sharedPreferencesService.getString(
        SpConstants.APP_VERSION,
        defaultValue: "",
      );
      String? _accessToken = await _sharedPreferencesService.getString(
        SpConstants.ACCESS_TOKEN,
        defaultValue: "",
      );
      var queryParams = {
        'access_token': _accessToken,
        'fromdate': "",
        'todate': "",
        'v': _appVersion,
      };

      Response res = await post(
        Uri.parse(ApiService.SET_VACATION),
        body: queryParams,
      );
      Map<String, dynamic> _resMap = await json.decode(res.body);
      if (_resMap['ResponseCode'] == 200) {
        return Right(true);
      } else {
        return Left(ApiError(message: "Something went Wrong"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, ConusmerOrders>> getOrders({
    required String limit,
  }) async {
    try {
      String? _accessToken = await _sharedPreferencesService.getString(
        SpConstants.ACCESS_TOKEN,
        defaultValue: '',
      );
      String? _version = await _sharedPreferencesService.getString(
        SpConstants.APP_VERSION,
        defaultValue: "",
      );
      var queryParams = {
        'access_token': _accessToken,
        'limit': limit,
        'v': _version,
      };
      var response = await (await _apiService.getDioClient()).get(
        ApiService.ORDERS_URI,
        queryParameters: queryParams,
      );
      Map<String, dynamic> _responseMap = json.decode(response.data);
      if (_responseMap["ResponseCode"] == 200) {
        return Right(ConusmerOrders.fromJson(_responseMap["response"]));
      } else {
        return Left(ApiError(message: "Can't get orders"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }
}
