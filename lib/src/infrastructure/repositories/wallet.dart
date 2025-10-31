import 'dart:convert';

import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/easebuzz_response.dart';
import 'package:dailymoo/src/infrastructure/models/payment_response.dart';
import 'package:dailymoo/src/infrastructure/models/profile/wallet_balance.dart';
import 'package:dailymoo/src/infrastructure/models/razorpay_response.dart';
import 'package:dailymoo/src/infrastructure/models/token_response.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dartz/dartz.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class WalletRepository {
  Future<Either<ApiError, WalletBalance>> getWallet();

  Future<Either<ApiError, CfTokenResponse>> getCashFreeToken({
    required String oid,
    required String amount,
    required String coupon,
  });

  Future<Either<ApiError, String>> getPaytmToken({
    required String amount,
    required String cid,
    required String coupon,
    required String mid,
    required String oid,
    required String paytmCode,
    required int staging,
  });

  Future<Either<ApiError, String>> getRazorpayOrderId({
    required String amount,
    required String orderId,
  });

  Future<Either<ApiError, int>> getServisableStatus();
}

class WalletImplementation implements WalletRepository {
  final ApiService _apiService = getIt<ApiService>();
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();
  @override
  Future<Either<ApiError, WalletBalance>> getWallet() async {
    try {
      String? _version = '';
      final PackageInfo packageInfo = await PackageInfo.fromPlatform();

      _version = packageInfo.version.replaceAll('.', '');

      String? _accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
      if (_accessToken!.isNotEmpty) {
        var queryParams = {'access_token': _accessToken, 'v': _version};
        var response = await (await _apiService.getDioClient())
            .get(ApiService.WALLET_BALANCE, queryParameters: queryParams);
        Map<String, dynamic> _responseMap = json.decode(response.data);
        if (_responseMap["ResponseCode"] == 200) {
          return Right(WalletBalance.fromJson(_responseMap["response"]));
        } else if (_responseMap['ResponseCode'] == 401) {
          return Left(ApiError(
            message: _responseMap["ResponseMsg"],
          ));
        } else {
          return Left(ApiError(message: "Can't get wallet "));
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
  Future<Either<ApiError, CfTokenResponse>> getCashFreeToken(
      {required String oid,
      required String amount,
      required String coupon}) async {
    try {
      String? _version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      var queryParams = {
        'orderId': oid,
        'amount': amount.toString(),
        'coupon': coupon,
        "v": AppConstants.getAppVersion(),
      };
      var response = await (await _apiService.getDioClient())
          .get(ApiService.CASHFREE_TOKEN, queryParameters: queryParams);
      print('api called response ${response.toString()}');
      CfTokenResponse _cfresponse =
          CfTokenResponse.fromJson(json.decode(response.data));
      print('api called cftoken response ${_cfresponse.toString()}');
      return Right(_cfresponse);
    } catch (e, stacktrace) {
      print('api issues');
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, String>> getPaytmToken({
    required String amount,
    required String cid,
    required String coupon,
    required String mid,
    required String oid,
    required String paytmCode,
    required int staging,
  }) async {
    try {
      SharedPreferences _shared = await SharedPreferences.getInstance();
      String v = _shared.getString('appVer') ?? '';
      var queryParams = {
        'amount': amount,
        'code': paytmCode,
        'coupon': coupon,
        'custId': cid,
        'mId': mid,
        'orderId': oid,
        'staging': staging,
        'v': v,
      };

      final response = await (await _apiService.getDioClient())
          .get(ApiService.PAYTM_TOKEN, queryParameters: queryParams);
      final txnToken =
          PaymentResponse.fromJson(json.decode(response.data)).body?.txnToken ??
              '';
      return Right(txnToken);
    } catch (e, stackTrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stackTrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, String>> getRazorpayOrderId({
    required String amount,
    required String orderId,
  }) async {
    try {
      SharedPreferences _shared = await SharedPreferences.getInstance();
      String v = _shared.getString('appVer') ?? '';
      final queryParams = {
        'amount': amount,
        'orderId': orderId,
        'staging': 1,
        'v': v,
      };
      final response = await (await _apiService.getDioClient())
          .get(ApiService.RAZORPAY_OID, queryParameters: queryParams);
      final razorPayResult =
          RazorpayResult.fromJson(json.decode(response.data));
      return Right(razorPayResult.orderId);
    } catch (e, stackTrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stackTrace);
      return Left(ApiError(message: 'Something went wrong'));
    }
  }

  Future<Either<ApiError, String>> getEasebuzzHashKey({
    required String cid,
    required String amount,
    required String orderId,
  }) async {
    try {
      SharedPreferences _shared = await SharedPreferences.getInstance();
      String v = _shared.getString('appVer') ?? '';
      final queryParams = {
        'cid': cid,
        'amount': amount,
        // 'staging': 1,
        // 'v': v,
      };
      final response = await (await _apiService.getDioClient())
          .get(ApiService.EASEBUZZ_HASH, queryParameters: queryParams);
      final easebuzzPayResult =
          EasebuzzResult.fromJson(json.decode(response.data));
      return Right(easebuzzPayResult.accessKey);
    } catch (e, stackTrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stackTrace);
      return Left(ApiError(message: 'Something went wrong, please try again!'));
    }
  }

  @override
  Future<Either<ApiError, int>> getServisableStatus() async {
    try {
      final accessToken =
          await _sharedPreferencesService.getString(SpConstants.ACCESS_TOKEN) ??
              '';
      final response = await (await _apiService.getDioClient())
          .get(ApiService.checkAddress, queryParameters: {
        'access_token': accessToken,
      });
      if (response.data['ResponseCode'] == 200) {
        return Right(response.data['response']);
      } else {
        return Left(ApiError(message: response.data['ResponseMsg'].toString()));
      }
    } catch (e, stackTrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stackTrace);
      return Left(ApiError(message: 'Something went wrong'));
    }
  }
}
