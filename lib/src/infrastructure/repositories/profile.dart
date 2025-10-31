import 'dart:convert';

import 'package:bot_toast/bot_toast.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/address_model.dart';
import 'package:dailymoo/src/infrastructure/models/addresscheck_mode.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/customer_profile.dart';
import 'package:dailymoo/src/infrastructure/models/profile/saveaddressresponse.dart';
import 'package:dailymoo/src/infrastructure/models/scratch_cards.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart';

abstract class ProfileRepository {
  Future<Either<ApiError, CustomerProfile>> getProfile();
  Future<Either<ApiError, List<ScratchCard>>> getScratchCard();
  Future<Either<ApiError, AddressModel>> getAddress({
    required String pid,
  });
  Future<Either<ApiError, AddressConfigModel>> checkAddress();
  Future<Either<ApiError, SaveAddressResponse>> saveAddress({
    required String address,
    required String landmark,
    required String label,
    required String latitude,
    required String longitude,
    required String google,
    required String pincode,
    required String deliverCno,
    required String deliverTo,
    required String region,
    required String area,
    required String subarea,
    required int len,
  });
  Future<Either<ApiError, String>> deleteAddress({required String addressid});
  Future<Either<ApiError, bool>> editProfile(
      {required String name, required String email, required String dob});
  Future<Either<ApiError, List<String>>> getRegions();
  Future<Either<ApiError, List<Map<String, dynamic>>>> getRegionsWithId();
}

class ProfileImplementation implements ProfileRepository {
  final ApiService _apiService = getIt<ApiService>();
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();
  @override
  Future<Either<ApiError, CustomerProfile>> getProfile() async {
    try {
      String? accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
      String? version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      if (accessToken!.isNotEmpty) {
        var queryParams = {'access_token': accessToken, 'v': version};
        var response = await (await _apiService.getDioClient()).get(
          ApiService.PROFILE_URI,
          queryParameters: queryParams,
        );
        Map<String, dynamic> _responseMap = json.decode(response.data);
        // print('UserId ${_responseMap['response']['profile']['id']}');
        if (_responseMap["ResponseCode"] == 200) {
          return Right(CustomerProfile.fromJson(_responseMap["response"]));
        } else {
          return Left(ApiError(message: "Can't get profile"));
        }
      } else {
        // await _clearCacheAndLogout();
        return Left(ApiError(message: "Invalid token"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  // Future<void> _clearCacheAndLogout() async {
  //   AppEventHandler.sendEvent(
  //     eventName: AppEvents.LOGOUT,
  //     eventValue: {},
  //   );
  //   await _sharedPreferencesService.setString(SpConstants.ACCESS_TOKEN, "");
  //   await _sharedPreferencesService.setString(
  //       SpConstants.TEMP_ACCESS_TOKEN, "");
  //   await _sharedPreferencesService.setString(SpConstants.NAME, "Guest");
  //   await _sharedPreferencesService.setString(SpConstants.ADDRESS, "");
  //   await _sharedPreferencesService.setString(SpConstants.REFERAL_NAME, "");
  //   await _sharedPreferencesService.setString(SpConstants.REFERAL_CODE, "");
  //   await _sharedPreferencesService.setBool(SpConstants.IS_VERIFIED, false);
  //   await _sharedPreferencesService.setString(SpConstants.CONTACT_NUMBER, "");
  //   await _sharedPreferencesService.setString(SpConstants.CUSTOMER_TYPE, "1");
  //   // FlutterBranchSdk.logout();
  //   // context.read<AddMoneyController>().reset();
  //   Get.offAll(
  //     () => PhoneAuthScreen(
  //       path: "/profile",
  //       args: "",
  //     ),
  //   )!
  //       .then((value) => GlobalNavBar(index: 0));
  // }

  @override
  Future<Either<ApiError, AddressModel>> getAddress(
      {required String pid}) async {
    try {
      String? accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
      String? version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      // final productId = 2;
      //  HelpController().productId;
      // print('pid $productId');
      print('addis $pid');
      if (accessToken!.isNotEmpty) {
        var queryParams = {
          'access_token': accessToken,
          'pid': pid,
          'v': version
        };
        var response = await (await _apiService.getDioClient()).get(
          ApiService.ADDRESS_URI,
          queryParameters: queryParams,
        );
        Map<String, dynamic> _responseMap = json.decode(response.data);
        if (_responseMap["ResponseCode"] == 200) {
          return Right(AddressModel.fromJson(_responseMap["response"]));
        } else {
          return Left(
              ApiError(message: _responseMap["ResponseMsg"].toString()));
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
  Future<Either<ApiError, AddressConfigModel>> checkAddress() async {
    try {
      String _region =
          await _sharedPreferencesService.getString(SpConstants.ADDRESS) ?? '';
      print('myregion $_region');
      var queryParams = {
        'region_name': _region,
      };
      var response = await (await _apiService.getDioClient())
          .get(ApiService.ADDRESS_CHECK, queryParameters: queryParams);
      print('coming here');
      Map<String, dynamic> _responseMap;
      if (response.data is String) {
        _responseMap = json.decode(response.data);
      } else {
        _responseMap = response.data;
      }
      if (_responseMap["ResponseCode"] == 200) {
        return Right(AddressConfigModel.fromJson(_responseMap));
      } else {
        return Left(ApiError(message: _responseMap["ResponseMsg"].toString()));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, List<ScratchCard>>> getScratchCard() async {
    try {
      String? accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
      String? version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      var queryParams = {'access_token': accessToken, 'v': version};
      var response = await (await _apiService.getDioClient()).get(
        ApiService.GET_CARD,
        queryParameters: queryParams,
      );
      Map<String, dynamic> _responseMap = json.decode(response.data);
      if (_responseMap["ResponseCode"] == 200) {
        return Right(scratchCardFromJson(
            (json.encode(_responseMap["response"])).toString()));
      } else {
        return Left(ApiError(message: "Can't get scratch card"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, String>> deleteAddress(
      {required String addressid}) async {
    try {
      String? accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
      String? version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      var queryParams = {
        'access_token': accessToken,
        'adid': addressid,
        'v': version,
      };
      Response res =
          await post(Uri.parse(ApiService.DELETE_ADDRESS), body: queryParams);
      Map<String, dynamic> _resMap = await json.decode(res.body);
      if (_resMap['ResponseCode'] == 200) {
        if (_resMap['ResponseMsg'] == "Address Delete Success") {
          return Right("Deleted");
        } else {
          return Left(ApiError(message: _resMap['ResponseMsg']));
        }
      } else {
        return Left(ApiError(message: _resMap['ResponseMsg']));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, SaveAddressResponse>> saveAddress({
    required String address,
    required String landmark,
    required String label,
    required String latitude,
    required String longitude,
    required String google,
    required String pincode,
    required String deliverCno,
    required String deliverTo,
    required String region,
    required String area,
    required String subarea,
    required int len,
  }) async {
    try {
      String? accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
      String? version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      String _region =
          await _sharedPreferencesService.getString(SpConstants.ADDRESS) ?? '';
      Map<String, dynamic> body = {
        'access_token': accessToken,
        'v': version,
        'address': address.trim(),
        'landmark': landmark.trim(),
        'label': label.trim(),
        'latitude': latitude,
        "longitude": longitude,
        "google": google,
        "pincode": pincode,
        "deliver_cno": deliverCno,
        "deliver_to": deliverTo,
        "region": region,
        "selected_region": _region,
        "area": area,
        "subarea": subarea,
      };
      Response response = await post(
        Uri.parse(ApiService.SAVE_ADDRESS),
        body: body,
      );
      Map<String, dynamic> responseMap = jsonDecode(response.body);
      if (responseMap["ResponseCode"] == 200) {
        return Right(SaveAddressResponse(
            status: true, message: responseMap["ResponseMsg"]));
      } else {
        body["reason"] = responseMap["ResponseMsg"];
        return Right(SaveAddressResponse(
            status: false, message: responseMap["ResponseMsg"]));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, bool>> editProfile(
      {required String name,
      required String email,
      required String dob}) async {
    try {
      String? _accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: '');
      String? _version = await _sharedPreferencesService
          .getString(SpConstants.APP_VERSION, defaultValue: "");
      await _sharedPreferencesService.setString(SpConstants.NAME, name);
      Map<String, dynamic> body = {
        'access_token': _accessToken,
        'name': name,
        'email': email,
        'dob': dob,
        'v': _version,
      };
      Response response =
          await post(Uri.parse(ApiService.EDIT_URI), body: body);
      Map<String, dynamic> responseMap = jsonDecode(response.body);
      if (responseMap["ResponseMsg"] == "Profile updated") {
        BotToast.showText(
            text: responseMap["ResponseMsg"], duration: Duration(seconds: 4));
        return Right(true);
      } else {
        BotToast.showText(
            text: responseMap["ResponseMsg"], duration: Duration(seconds: 4));
        return Right(false);
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, List<String>>> getRegions() async {
    try {
      Response _response = await get(
        Uri.parse(ApiService.GET_REGIONS),
      );
      final _regions = <String>[];
      List<dynamic> _responseList = json.decode(_response.body);
      for (var region in _responseList) {
        _regions.add(region['region']);
      }
      //print(_responseMap);
      //final _regions =
      //List<String>.from(json.decode(_response.body).map((region) {
      //final _regionJson = region.toJson();
      //print('s12345: ${_regionJson['region']}');
      //return _regionJson["region"];
      //}));
      return Right(_regions);
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      print(e);
      print(stacktrace);
      return Left(ApiError(message: 'Something Went wrong'));
    }
  }

  @override
  Future<Either<ApiError, List<Map<String, dynamic>>>>
      getRegionsWithId() async {
    try {
      Response _response = await get(Uri.parse(ApiService.GET_REGIONS));
      final List<Map<String, dynamic>> _regions = [];
      List<dynamic> _responseList = json.decode(_response.body);
      for (var region in _responseList) {
        _regions.add({
          'id': region['id'],
          'region': region['region'],
        });
      }
      return Right(_regions);
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: 'Something Went wrong'));
    }
  }
}
