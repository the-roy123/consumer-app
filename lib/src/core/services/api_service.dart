import 'dart:io';

import 'package:catcher_2/catcher_2.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
// import 'package:fk_user_agent/fk_user_agent.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

@injectable
class ApiService {
    static const String appUrl = 'app/';
    static const envMode = AppConstants.ENV == 'PROD' ? 'api' : 'apidev';
    static const String domain       = 'https://$envMode.dailymoo.in';
    static const String BASE_URL     = '$domain/$appUrl';
    static const String CONFIG_URI   = "$domain/${AppConstants.ENV == 'PROD'? 'config/consumer-app' : 'testconfig/consumer-app'}";
    static const String CONFIG_PLACE = '$domain/admin/location/list?get=url';
  static const String ASSETS_API     = "https://assets.dailymoo.in/";
  static const String OFFERS_TERMS =
      "https://terms.dailymoo.in/offer?offername=";
  static const String PRODUCT_URI = BASE_URL + "product";
  static const String PRODUCT_REGION = BASE_URL + "product-all";
  static const String ORDERS_URI = BASE_URL + "order";
  static const String REGISTER_URI = BASE_URL + "auth/register";
  static const String EDIT_URI = BASE_URL + "auth/edit-profile";
  static const String AUTH_URI = BASE_URL + "auth/";
  static const String CURRENT_URI = BASE_URL + "subscription";
  static const String WEEKLY_SUBS = BASE_URL + "weekly-subscription";
  static const String SAVE_ADDRESS = BASE_URL + "add/address";
  static const String AVAILABLE_REGION_URI = BASE_URL + "location";
  static const String PROFILE_URI = BASE_URL + "profile";
  static const String SUB_UPDATE = BASE_URL + "update-subscription";
  static const String TRANSACTION_URI = BASE_URL + "transactions";
  static const String ADDRESS_URI      = BASE_URL + "address-list-with-pid";
  static const String ADDRESS_LIST_URI = BASE_URL + "/v2/address-list";
  static const String ADDRESS_CHECK = BASE_URL + "config";
  static const String PLACE_SUB = BASE_URL + "place-subscription";
  static const String PLACE_BASKET = BASE_URL + "place-basket";
  static const String CHECK_BASKET = BASE_URL + "check-basket-product";
  static const String WALLET_BALANCE = BASE_URL + "wallet";
  static const String COUPONS = BASE_URL + "coupon";
  static const String PAUSE_SUB = BASE_URL + "pause-subscription";
  static const String RESUME_SUB = BASE_URL + "resume-subscription";
  static const String CHECK_SUB = BASE_URL + "check-subscription";
  static const String RECENT_TRANSACTION = BASE_URL + "transactions-change";
  static const String MODIFY_SUB_DETAIL = BASE_URL + "modifysub-details";
  static const String MODIFY_SUB = BASE_URL + "modify-subscription";
  static const String VERSION = BASE_URL + "app-version";
  static const String GET_CARD = BASE_URL + "get-scratchcard";
  static const String REEDEM_CARD = BASE_URL + "reedem-scratchcard";
  static const String REQUEST = BASE_URL + "request-address";
  static const String FUTURE_SUBS = BASE_URL + "future-subscription";
  static const String OFFERS = BASE_URL + "offer";
  static const String SET_VACATION = BASE_URL + "set-vacation";
  static const String CHECK_VACATION = BASE_URL + "check-vacation";
  static const String CHECK_VACATION_DATE =
      BASE_URL + "check-vacation-start-date";
  static const String NOTIFICATIONS = BASE_URL + "notifications";
  static const String DELETE_SUB = BASE_URL + "delete-subscription";
  static const String DELETE_ADDRESS = BASE_URL + "delete-address";
  static const String EDIT_ADDRESS = BASE_URL + "edit-address";
  static const String GET_REGIONS = BASE_URL + 'get-regions';
  static const String PAYTM_URL =
      "https://payment.dailymoo.in/paytm/allinone/process";
  // static const String SEND_OTP = BASE_URL + "auth/send-otp";
  static const String NEW_SEND_OTP = BASE_URL + "auth/otp";
  static const String VERIFY_OTP = BASE_URL + "auth/verify-otp";
  static const String CHECK_OTP = BASE_URL + "auth/check-otp";
  static const String FAQ = BASE_URL + "faq";
  static const String PRODUCT_RECOMMEND = BASE_URL + "recommended-product";
  static const String LOGOUT = BASE_URL + 'auth/logout';
  static const String SUBMIT_IMEI = BASE_URL + 'submit-imei';
  static const String checkAddress = BASE_URL + 'check-address';

  static const String CASHFREE_TOKEN = AppConstants.ENV == 'PROD'
    ? 'https://payment.dailymoo.in/cashfree/web/v2022-09-01/initiate' 
    : 'https://dev-payment.dailymoo.in/cashfree/web/v2022-09-01/initiate';
  static const String PAYTM_TOKEN =
      'https://payment.dailymoo.in/paytm/allinone/initiate';
  static const String RAZORPAY_OID =
      'https://payment.dailymoo.in/razorpay/initiate';
  static const String EASEBUZZ_HASH = 'https://payment.dailymoo.in/easebuzz';
  static const String discordWebHook =
      "https://discord.com/api/webhooks/881113261133692948/5pMMoFzHXbNwImPK8oQ_amvtLgDHevdYUG8Y6l4Ecj7XhAo0wRIMYBTrnzFf6J1LgTWx";

  void sendErrorReport({dynamic error, dynamic stackTrace}) {
    Catcher2.reportCheckedError(error, stackTrace);
  }

  Future<Dio> getDioClient() async {
    final SharedPreferencesService _sharedPreferencesService =
        getIt<SharedPreferencesService>();
    String? userAccessToken =
        await _sharedPreferencesService.getString(SpConstants.ACCESS_TOKEN);
    final Dio _dio = Dio();
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    _dio
      ..options.headers.addAll({
        'Content-Type': 'application/json;charset=UTF-8',
        'Accept': 'application/json',
        'ACCESSTOKEN': '$userAccessToken',
        'APPVERSION': packageInfo.version,
        'appBuildNumber': packageInfo.buildNumber,
        'deviceOS': Platform.operatingSystem,
        // "Authorization": "Bearer $userAccessToken",
      })
      ..interceptors.clear()
      ..options.baseUrl = ApiService.BASE_URL;
    if (kReleaseMode == false) {
      _dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 90,
        ),
      );
    }

    // (_dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
    //     (HttpClient client) {
    //   client.badCertificateCallback =
    //       (X509Certificate cert, String host, int port) => true;
    //   return client;
    // };

    _dio.httpClientAdapter = IOHttpClientAdapter(
      createHttpClient: () {
        // Don't trust any certificate just because their root cert is trusted.
        final HttpClient client =
            HttpClient(context: SecurityContext(withTrustedRoots: false));
        // You can test the intermediate / root cert here. We just ignore it.
        client.badCertificateCallback =
            ((X509Certificate cert, String host, int port) => true);
        return client;
      },
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest:
            (RequestOptions options, RequestInterceptorHandler handler) async {
          options.headers = {
            'Content-Type': 'application/json;charset=UTF-8',
            'ACCESSTOKEN': '$userAccessToken',
            'APPVERSION': packageInfo.version,
            'appBuildNumber': packageInfo.buildNumber,
            'deviceOS': Platform.operatingSystem,
          };
          options.baseUrl = ApiService.BASE_URL;
          return handler.next(options);
        },
        onResponse: (response, handler) {
          return handler.next(response);
        },
        onError: (error, handler) {
          if (error.response != null) {
            if (error.response!.statusCode != null &&
                error.response!.statusCode != 401) {
              Catcher2.reportCheckedError(error, error.response);
            }
          }
          return handler.next(error);
        },
      ),
    );
    return _dio;
  }
}
