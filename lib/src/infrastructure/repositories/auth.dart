import 'dart:convert';
import 'dart:io';

import 'package:bot_toast/bot_toast.dart';
import 'package:clevertap_plugin/clevertap_plugin.dart';
import 'package:dailymoo/src/core/app_events.dart';
import 'package:dailymoo/src/core/appeventhandler.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/core/util.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/login_success.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dartz/dartz.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:velocity_x/velocity_x.dart';

abstract class AuthRepository {
  Future<Either<ApiError, bool>> isUserLogin();
  Future<Either<ApiError, bool>> isNewUser();
  Future<Either<ApiError, bool>> logout();
  Future<Either<ApiError, String>> downLoadandsave({
    required String url,
    required String fileName,
  });
  Future<Either<ApiError, dynamic>> sendOTP({
    String cno,
    String action,
    String signature,
    String attempt,
    required String countryCode,
  });
  Future<Either<ApiError, String>> verifyOTP({String phone, String code});
  Future<Either<ApiError, bool>> prefCheck({
    String? phone,
    String? path,
    dynamic args,
    required BuildContext context,
  });
  Future<Either<ApiError, bool>> register(
    String dob,
    String referal,
    String name,
    String email, {
    RoundedLoadingButtonController button,
    String path,
    dynamic args,
  });
  Future<Either<ApiError, bool>> sendImei();
}

class AuthImplementation implements AuthRepository {
  final ApiService _apiService = getIt<ApiService>();
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();

  Map<String, dynamic> _readAndroidBuildData(AndroidDeviceInfo build) {
    return <String, dynamic>{
      'version.securityPatch': build.version.securityPatch,
      'version.sdkInt': build.version.sdkInt,
      'version.release': build.version.release,
      'version.previewSdkInt': build.version.previewSdkInt,
      'version.incremental': build.version.incremental,
      'version.codename': build.version.codename,
      'version.baseOS': build.version.baseOS,
      'board': build.board,
      'bootloader': build.bootloader,
      'brand': build.brand,
      'device': build.device,
      'display': build.display,
      'fingerprint': build.fingerprint,
      'hardware': build.hardware,
      'host': build.host,
      'id': build.id,
      'manufacturer': build.manufacturer,
      'model': build.model,
      'product': build.product,
      'supported32BitAbis': build.supported32BitAbis,
      'supported64BitAbis': build.supported64BitAbis,
      'supportedAbis': build.supportedAbis,
      'tags': build.tags,
      'type': build.type,
      'isPhysicalDevice': build.isPhysicalDevice,
      'androidId': build.id,
      'systemFeatures': build.systemFeatures,
    };
  }

  Map<String, dynamic> _readIosDeviceInfo(IosDeviceInfo data) {
    return <String, dynamic>{
      'name': data.name,
      'systemName': data.systemName,
      'systemVersion': data.systemVersion,
      'model': data.model,
      'localizedModel': data.localizedModel,
      'identifierForVendor': data.identifierForVendor,
      'isPhysicalDevice': data.isPhysicalDevice,
      'utsname.sysname:': data.utsname.sysname,
      'utsname.nodename:': data.utsname.nodename,
      'utsname.release:': data.utsname.release,
      'utsname.version:': data.utsname.version,
      'utsname.machine:': data.utsname.machine,
    };
  }

  late Map<String, dynamic> deviceData;
  String udid = "";
  Future<Map<String, dynamic>> _deviceInfo() async {
    final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
    try {
      if (Platform.isAndroid) {
        deviceData = _readAndroidBuildData(await deviceInfoPlugin.androidInfo);
      } else if (Platform.isIOS) {
        deviceData = _readIosDeviceInfo(await deviceInfoPlugin.iosInfo);
        // udid = await FlutterUdid.udid;
      }
    } on PlatformException {
      deviceData = <String, dynamic>{
        'Error:': 'Failed to get platform version.',
      };
    }
    return deviceData;
  }

  @override
  Future<Either<ApiError, bool>> isUserLogin() async {
    try {
      bool? isVerified = await _sharedPreferencesService.getBool(
        SpConstants.IS_VERIFIED,
        defaultValue: false,
      );
      PackageInfo info = await PackageInfo.fromPlatform();
      int currentVersion = int.parse(info.version.replaceAll(".", "").trim());
      await _sharedPreferencesService.setString(
        SpConstants.APP_VERSION,
        "$currentVersion",
      );
      return Right(isVerified!);
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, bool>> isNewUser() async {
    try {
      bool? isNewUser = await _sharedPreferencesService.getBool(
        SpConstants.NEW_INTRO_USER,
        defaultValue: true,
      );
      return Right(isNewUser!);
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, String>> downLoadandsave({
    required String url,
    required String fileName,
  }) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final String filePath = '${directory.path}/$fileName';
      var responce = await (await _apiService.getDioClient()).get(url);
      final File file = File(filePath);
      await file.writeAsBytes(utf8.encode(responce.data));
      return Right(filePath);
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  Future<Either<ApiError, dynamic>> sendOTP({
    String? cno,
    String? action,
    String? signature,
    String? attempt,
    required String countryCode,
  }) async {
    final timestamp = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    final rawData = jsonEncode({
      'contact_no_$timestamp': cno,
      'country_code': countryCode,
    });

    final data = Utils.encrypt(rawData);
    final platform = Platform.operatingSystem;

    final signature = Utils.createSignature(
      rawData,
      timestamp,
      platform,
      packageInfo.version,
    );

    print('Encrypted data.....');
    print(data);

    print(signature);

    try {
      final dio = new Dio();
      final url = ApiService.NEW_SEND_OTP;

      final headers = {
        'X-TIMESTAMP': timestamp.toString(),
        'X-SIGNATURE': signature,
        'Content-Type': 'text/plain',
        'deviceOS': platform,
        'appversion': packageInfo.version,
      };

      final response = await dio.put(
        url,
        data: data,
        options: Options(headers: headers),
      );

      Map<String, dynamic> _responseMap = response.data;

      if (_responseMap["ResponseCode"] == 200) {
        return Right(_responseMap["response"].toString());
      } else {
        return Left(ApiError(message: "Cannot verify number"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      // Handle DioError with a 500 status code
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, String>> verifyOTP({
    String? phone,
    String? code,
  }) async {
    try {
      String? _version = await _sharedPreferencesService.getString(
        SpConstants.APP_VERSION,
        defaultValue: "",
      );
      var queryParams = {'cno': phone, 'otp': code, 'v': _version};
      var response = await (await _apiService.getDioClient()).get(
        ApiService.VERIFY_OTP,
        queryParameters: queryParams,
      );
      Map<String, dynamic> _responseMap = json.decode(response.data);
      if (_responseMap["ResponseCode"] == 200) {
        return Right(_responseMap["ResponseMsg"].toString());
      } else {
        return Left(ApiError(message: _responseMap["ResponseMsg"].toString()));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, bool>> logout() async {
    try {
      String? accessToken = await _sharedPreferencesService.getString(
        SpConstants.ACCESS_TOKEN,
        defaultValue: "",
      );
      String? tempAccessToken = await _sharedPreferencesService.getString(
        SpConstants.TEMP_ACCESS_TOKEN,
        defaultValue: "",
      );
      String? version = await _sharedPreferencesService.getString(
        SpConstants.APP_VERSION,
        defaultValue: "",
      );
      if (accessToken!.isNotEmpty || tempAccessToken!.isNotEmpty) {
        var queryParams = {
          'access_token': accessToken.isEmpty ? tempAccessToken : accessToken,
          'v': version,
        };
        var response = await (await _apiService.getDioClient()).get(
          ApiService.LOGOUT,
          queryParameters: queryParams,
        );
        Map<String, dynamic> responseMap = json.decode(response.data);
        if (responseMap["ResponseCode"] == 200) {
          AppEventHandler.sendEvent(
            eventName: AppEvents.LOGOUT,
            eventValue: {},
          );
          await _sharedPreferencesService.setString(
            SpConstants.ACCESS_TOKEN,
            "",
          );
          await _sharedPreferencesService.setString(
            SpConstants.TEMP_ACCESS_TOKEN,
            "",
          );
          await _sharedPreferencesService.setString(SpConstants.NAME, "Guest");
          await _sharedPreferencesService.setString(SpConstants.ADDRESS, "");
          await _sharedPreferencesService.setString(
            SpConstants.REFERAL_NAME,
            "",
          );
          await _sharedPreferencesService.setString(
            SpConstants.REFERAL_CODE,
            "",
          );
          await _sharedPreferencesService.setBool(
            SpConstants.IS_VERIFIED,
            false,
          );
          await _sharedPreferencesService.setString(
            SpConstants.CONTACT_NUMBER,
            "",
          );
          await _sharedPreferencesService.setString(
            SpConstants.CUSTOMER_TYPE,
            "1",
          );

          return const Right(true);
        } else {
          CleverTapPlugin.recordEvent("Customer Logout Failed", {});
          await _sharedPreferencesService.setString(
            SpConstants.TEMP_ACCESS_TOKEN,
            "",
          );
          return const Right(false);
        }
      } else {
        return Left(ApiError(message: "Something Went wrong"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, bool>> prefCheck({
    String? phone,
    String? path,
    dynamic args,
    required BuildContext context,
  }) async {
    try {
      String? fcmToken = 'no-token';
      if (Platform.isAndroid) {
        FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
        try {
          fcmToken = await _firebaseMessaging.getToken();
        } catch (_) {}
        ;
        fcmToken = fcmToken ?? 'no-token';
      }
      Map _body;
      await _sharedPreferencesService.setBool(SpConstants.OLD_USER, true);
      await _sharedPreferencesService.setString(
        SpConstants.CONTACT_NUMBER,
        phone!,
      );
      Map<String, dynamic> device = await _deviceInfo();
      String imei = (Platform.isAndroid)
          ? device['androidId']
          : device['identifierForVendor'];
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      Map deviceInfoParam = {
        "uuid": (Platform.isAndroid)
            ? device['androidId']
            : device['identifierForVendor'],
        "model": (Platform.isAndroid) ? device["model"] : device["model"],
        "bitsrate": (Platform.isAndroid)
            ? device["supported32BitAbis"].isNotEmpty
                  ? "x86"
                  : "x64"
            : device["utsname.machine"],
        "osver": (Platform.isAndroid)
            ? device["version.release"].toString()
            : device["systemVersion"].toString(),
        "brand": (Platform.isAndroid) ? device["brand"] ?? "" : "Apple",
        "manufacture": (Platform.isAndroid) ? device["manufacturer"] : "Apple",
      };
      _body = {
        'accessToken': "$phone",
        'imei': "$imei",
        'device': jsonEncode(deviceInfoParam),
        'deviceInfo': jsonEncode(deviceData),
        'fcmToken': "$fcmToken",
        'appver': "${packageInfo.version}",
        'platform': "${Platform.operatingSystem}",
      };
      http.Response response = await http.post(
        Uri.parse(ApiService.AUTH_URI),
        body: _body,
      );
      Map<String, dynamic> responseBody = jsonDecode(response.body);
      LoginSuccess loginSuccess;
      if (responseBody['ResponseMsg'] == "Create Account") {
        debugPrint("create account");
        await _sharedPreferencesService.setString(
          SpConstants.TEMP_ACCESS_TOKEN,
          responseBody['response']['access_token'],
        );
        return const Right(false);
      } else if (responseBody['ResponseMsg'] == "Login Success") {
        loginSuccess = loginSuccessFromJson(
          json.encode(responseBody["response"]).toString(),
        );
        Map<String, dynamic> profile = {
          "Name": "${loginSuccess.name}",
          "Identity": "${loginSuccess.id}",
          "Phone": "${loginSuccess.cno}",
          "Email": "${loginSuccess.email}",
          "Location": "${loginSuccess.region}",
          "CustomerType": "${loginSuccess.customer_type}",
        };
        if (loginSuccess.dob != null || loginSuccess.dob!.isNotEmpty) {
          profile["DOB"] = "${DateTime.parse(loginSuccess.dob!)}";
        }
        CleverTapPlugin.onUserLogin(profile);
        double lat = (loginSuccess.latitude != null)
            ? double.parse(loginSuccess.latitude!)
            : 0;
        double lng = (loginSuccess.longitude != null)
            ? double.parse(loginSuccess.longitude!)
            : 0;
        CleverTapPlugin.setLocation(lat, lng);
        CleverTapPlugin.enablePersonalization();
        await _sharedPreferencesService.setString(
          SpConstants.TEMP_ACCESS_TOKEN,
          loginSuccess.accessToken!,
        );
        await _sharedPreferencesService.setString(
          SpConstants.ACCESS_TOKEN,
          loginSuccess.accessToken!,
        );
        await _sharedPreferencesService.setString(
          SpConstants.NAME,
          loginSuccess.name!,
        );

        await _sharedPreferencesService.setString(
          SpConstants.CUSTOMER_TYPE,
          loginSuccess.customer_type!,
        );

        if (loginSuccess.region != null) {
          await _sharedPreferencesService.setString(
            SpConstants.ADDRESS,
            loginSuccess.region!,
          );
        }
        await _sharedPreferencesService.setBool(SpConstants.IS_VERIFIED, true);
        BotToast.showText(text: "Login Successful");
      } else {
        BotToast.showText(text: responseBody['ResponseMsg']);
      }
      return const Right(true);
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  Future<Either<ApiError, bool>> register(
    String dob,
    String referal,
    String name,
    String email, {
    RoundedLoadingButtonController? button,
    String? path,
    dynamic args,
  }) async {
    try {
      bool _result = false;
      String? fcmToken = 'no-token';
      if (Platform.isAndroid) {
        FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
        try {
          fcmToken = await _firebaseMessaging.getToken();
        } catch (_) {}
        ;
        fcmToken = fcmToken ?? 'no-token';
      }
      String? accessToken = await _sharedPreferencesService.getString(
        SpConstants.TEMP_ACCESS_TOKEN,
        defaultValue: "",
      );

      String? isQrCode = await _sharedPreferencesService.getString(
        SpConstants.IS_QR_CODE,
        defaultValue: "false",
      );
      String? offerName = await _sharedPreferencesService.getString(
        "offerName",
        defaultValue: "null",
      );
      // String? cno = await _sharedPreferencesService
      //     .getString(SpConstants.CONTACT_NUMBER, defaultValue: "");
      Map<String, dynamic> device = await _deviceInfo();
      String imei = (Platform.isAndroid)
          ? device['androidId']
          : device['identifierForVendor'];
      PackageInfo packageInfo = await PackageInfo.fromPlatform();

      Map deviceInfoParam = {
        "uuid": (Platform.isAndroid)
            ? device['androidId']
            : device['identifierForVendor'],
        "model": (Platform.isAndroid) ? device["model"] : device["model"],
        "bitsrate": (Platform.isAndroid)
            ? device["supported32BitAbis"].isNotEmpty
                  ? "x86"
                  : "x64"
            : device["utsname.machine"],
        "osver": (Platform.isAndroid)
            ? device["version.release"].toString()
            : device["systemVersion"].toString(),
        "brand": (Platform.isAndroid) ? device["brand"] ?? "" : "Apple",
        "manufacture": (Platform.isAndroid) ? device["manufacturer"] : "Apple",
      };
      http.Response response = await http.post(
        Uri.parse(ApiService.REGISTER_URI),
        body: {
          'name': name,
          'email': email,
          'access_token': accessToken,
          'dob': dob,
          'refcode': referal,
          'appver': packageInfo.version,
          'platform': Platform.operatingSystem,
          'device': jsonEncode(deviceInfoParam),
          'imei': imei,
          'fcmToken': fcmToken,
          'isFromQrCode': isQrCode,
          'offerName': offerName,
        },
      );
      print('coming here 1');
      Map<String, dynamic> registerMap = jsonDecode(response.body);
      print('coming here 2');
      if (registerMap["ResponseMsg"].contains(
        "Already registered with this number",
      )) {
        BotToast.showText(text: registerMap["ResponseMsg"]);
        button?.reset();
      } else if (registerMap["ResponseMsg"].contains(
        "Already registered with this email",
      )) {
        BotToast.showText(text: registerMap["ResponseMsg"]);
        button?.reset();
      } else if (registerMap["ResponseMsg"].contains(
        "Registration successful",
      )) {
        LoginSuccess loginSuccess = loginSuccessFromJson(
          json.encode(registerMap["response"]).toString(),
        );
        Map<String, dynamic> profile = {
          "Name": "${loginSuccess.name}",
          "Identity": "${loginSuccess.id}",
          "Phone": "${loginSuccess.cno}",
          "Email": "${loginSuccess.email}",
          "Location": "${loginSuccess.region}",
          "customer_type": "${loginSuccess.customer_type}",
        };
        if (loginSuccess.dob != null) {
          if (loginSuccess.dob!.isNotEmpty) {
            profile["DOB"] = "${DateTime.parse(loginSuccess.dob!)}";
          }
        }
        CleverTapPlugin.onUserLogin(profile);
        double lat = (loginSuccess.latitude != null)
            ? double.parse(loginSuccess.latitude!)
            : 0;
        double lng = (loginSuccess.longitude != null)
            ? double.parse(loginSuccess.longitude!)
            : 0;
        CleverTapPlugin.setLocation(lat, lng);
        CleverTapPlugin.enablePersonalization();
        await _sharedPreferencesService.setString(
          SpConstants.ACCESS_TOKEN,
          accessToken!,
        );
        BotToast.showText(text: registerMap["ResponseMsg"]);
        // FirebaseAnalytics().logEvent(name: "signedup");
        // FacebookAppEvents().logEvent(name: "signedup");
        button?.success();
        _result = true;

        //remove qr data
        await _sharedPreferencesService.setString(
          SpConstants.IS_QR_CODE,
          "false",
        );
      } else {
        AppEventHandler.sendEvent(
          eventName: AppEvents.REGISTER_FAILED,
          eventValue: registerMap["ResponseMsg"],
        );
        BotToast.showText(text: registerMap['ResponseMsg']);
        button?.reset();
      }
      return Right(_result);
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  Future<Either<ApiError, bool>> sendImei() async {
    try {
      Map<String, dynamic> device = await _deviceInfo();
      String? imei = (Platform.isAndroid)
          ? device['androidId']
          : device['identifierForVendor'];
      print('my imei ${imei}');
      String? token = await _sharedPreferencesService.getString(
        SpConstants.ACCESS_TOKEN,
      );
      String? cno = await _sharedPreferencesService.getString(
        SpConstants.CONTACT_NUMBER,
      );
      bool imeiCalled = (await _sharedPreferencesService.getBool(
        'imei_called',
        defaultValue: false,
      ))!;

      if (!imei.isEmptyOrNull &&
          !token.isEmptyOrNull &&
          !cno.isEmptyOrNull &&
          !imeiCalled) {
        var formData = FormData.fromMap({
          'imei': imei,
          'access_token': token,
          'cno': cno,
        });
        await (await _apiService.getDioClient()).post(
          ApiService.SUBMIT_IMEI,
          data: formData,
        );
        await _sharedPreferencesService.setBool('imei_called', true);
      }
      return Right(true);
    } catch (e, stackTrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stackTrace);
      return Right(true);
    }
  }
}
