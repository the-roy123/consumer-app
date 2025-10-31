import 'dart:convert';

import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/notifications.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dartz/dartz.dart';

abstract class NotificationRepository {
  Future<Either<ApiError, Notifications>> getNotification();
}

class NotificationImplementation implements NotificationRepository {
  final ApiService _apiService = getIt<ApiService>();
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();

  @override
  Future<Either<ApiError, Notifications>> getNotification() async {
    try {
      String? _appVersion = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      String? _accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
      if (_accessToken!.isNotEmpty) {
        var queryParams = {'access_token': _accessToken, 'v': _appVersion};
        var response = await (await _apiService.getDioClient())
            .get(ApiService.NOTIFICATIONS, queryParameters: queryParams);
        Map<String, dynamic> _responseMap = json.decode(response.data);
        if (_responseMap["ResponseCode"] == 200) {
          return Right(notificationsFromJson(
              json.encode(_responseMap["response"]).toString()));
        } else {
          return Left(ApiError(message: "Can't get response"));
        }
      } else {
        return Left(ApiError(message: "No accesstoken"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }
}
