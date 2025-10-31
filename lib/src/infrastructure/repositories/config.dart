import 'dart:convert';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/config.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dartz/dartz.dart';

abstract class ConfigRepository {
  Future<Either<ApiError, ConsumerConfig>> getConfigs();
  Future<Either<ApiError, dynamic>> getVersion();
}

class ConfigImplementation implements ConfigRepository {
  final ApiService _apiService = getIt<ApiService>();
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();
  @override
  Future<Either<ApiError, ConsumerConfig>> getConfigs() async {
    try {
      String? _version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      var queryParams = {'v': _version};
      var response = await (await _apiService.getDioClient()).get(
        ApiService.CONFIG_URI,
        queryParameters: queryParams,
      );
      if (response.statusCode == 200) {
        return Right(consumerConfigFromJson(response.data));
      } else {
        return Left(ApiError(message: "Can't get posts"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, dynamic>> getVersion() async {
    try {
      String? _version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      var queryParams = {'v': _version};
      var response = await (await _apiService.getDioClient()).get(
        ApiService.VERSION,
        queryParameters: queryParams,
      );
      Map<String, dynamic> _responseMap = json.decode(response.data);
      if (_responseMap["ResponseCode"] == 200) {
        return Right(_responseMap["response"]);
      } else {
        return Left(ApiError(message: "Can't get version"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }
}
