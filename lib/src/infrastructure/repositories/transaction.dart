import 'dart:convert';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/recent_transactions.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dartz/dartz.dart';

abstract class TransactionRepository {
  Future<Either<ApiError, RecentTransaction>> getRecentTransactions(
      {required String skip});
}

class TransactionImplementation implements TransactionRepository {
  final ApiService _apiService = getIt<ApiService>();
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();
  @override
  Future<Either<ApiError, RecentTransaction>> getRecentTransactions(
      {required String skip}) async {
    try {
      String? _accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: '');
      String? _version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      var queryParams = {
        'access_token': _accessToken,
        'v': _version,
        'skip': skip
      };
      var response = await (await _apiService.getDioClient()).get(
        ApiService.RECENT_TRANSACTION,
        queryParameters: queryParams,
      );
      Map<String, dynamic> _responseMap = json.decode(response.data);
      if (_responseMap["ResponseCode"] == 200) {
        return Right(RecentTransaction.fromJson(_responseMap["response"]));
      } else {
        return Left(ApiError(message: "Can't get Wallet response"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }
}
