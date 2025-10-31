import 'dart:convert';

import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/faq_model.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dartz/dartz.dart';

abstract class HelpRepository {
  Future<Either<ApiError, List<FaqModel>>> getFrequentQuestion();
}

class HelpImplementation implements HelpRepository {
  final ApiService _apiService = getIt<ApiService>();
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();
  @override
  Future<Either<ApiError, List<FaqModel>>> getFrequentQuestion() async {
    try {
      String? _version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      var queryParams = {'v': _version};
      var response = await (await _apiService.getDioClient()).get(
        ApiService.FAQ,
        queryParameters: queryParams,
      );
      Map<String, dynamic> _responseMap = json.decode(response.data);
      if (_responseMap["ResponseCode"] == 200) {
        return Right(
            faqModelFromJson(json.encode(_responseMap["response"]).toString()));
      } else {
        return Left(ApiError(message: "Can't get faq response"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }
}
