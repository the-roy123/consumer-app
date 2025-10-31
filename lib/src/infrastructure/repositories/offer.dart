import 'dart:convert';

import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/coupons.dart';
import 'package:dailymoo/src/infrastructure/models/offers.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dartz/dartz.dart';

abstract class OfferRepository {
  Future<Either<ApiError, Offers>> getOffers();
  Future<Either<ApiError, Coupons>> getCoupon({
    required String coupon,
    required String amount,
  });
}

class OfferImplementation implements OfferRepository {
  final ApiService _apiService = getIt<ApiService>();
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();
  @override
  Future<Either<ApiError, Offers>> getOffers() async {
    try {
      String? _appVersion = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      String? _accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
      String? _region =
          await _sharedPreferencesService.getString(SpConstants.ADDRESS);
      //var uri = Uri.parse(OFFERS);
      var queryParams = {
        'access_token': _accessToken,
        'v': _appVersion,
        'region': _region,
      };
      if (_accessToken!.isNotEmpty) {
        var response = await (await _apiService.getDioClient()).get(
          ApiService.OFFERS,
          queryParameters: queryParams,
        );
        Map<String, dynamic> _responseMap = json.decode(response.data);
        if (_responseMap["ResponseCode"] == 200) {
          return Right(Offers.fromJson(_responseMap["response"]));
        } else {
          return Left(response.data);
        }
      } else if (_accessToken.isEmpty) {
        var queryParams = {
          'v': _appVersion,
          'region': _region,
        };
        var response = await (await _apiService.getDioClient()).get(
          ApiService.OFFERS,
          queryParameters: queryParams,
        );
        Map<String, dynamic> _responseMap = json.decode(response.data);
        if (_responseMap["ResponseCode"] == 200) {
          return Right(Offers.fromJson(_responseMap["response"]));
        } else {
          return Left(response.data);
        }
      } else {
        return Left(ApiError(message: "No Access Token"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, Coupons>> getCoupon({
    required String coupon,
    required String amount,
  }) async {
    try {
      String? _appVersion = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      String? _accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
      var response = await (await _apiService.getDioClient()).get(
        ApiService.COUPONS,
        queryParameters: {
          'access_token': _accessToken,
          'coupon_code': coupon,
          "amount": amount,
          "v": _appVersion,
        },
      );
      final String responseString = response.data;
      Map<String, dynamic> _responseMap = json.decode(responseString);
      if (_responseMap["ResponseCode"] == 200) {
        return Right(couponsFromJson(
            (json.encode(_responseMap["response"])).toString()));
      } else {
        return Left(ApiError(message: "Something Went wrong"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }
}
