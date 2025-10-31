import 'dart:io';

class AppConstants {
  static const ENV = 'DEV';
  static const APP_NAME = 'Daily Moo';
  static const IOS_CURRENT_VERSION = "4.9.8";
  static const IOS_CURRENT_VERSION_NUM = 498;
  static const IOS_APP_STORE_ID = '';
  static const ANDROID_CURRENT_VERSION = "4.9.8";
  static const ANDROID_CURRENT_VERSION_NUM = 498;
  static const ANDROID_PLAY_STORE_PACKAGE_NAME = '';
  static const CUSTOMER_CARE_NUMBER = '123456789';
  static const String GOOGLE_API = "AIzaSyD7siDS5wiHnMH_PnEaLJIG-0-TxNjlNdE";
  static const String AFDEV_KEY = "Je39TFpjL5zFHRktDmixdL";
  static const String AFAPPID = "1441966280";
  static const String PAYMENT_GENERATE =
      "https://payment.dailymoo.in/paytm/web/process";
  static const String PAYMENT_vERIFY = "";
  static const String MID = "wEdvqL74130857661609";
  static const STATUS_LOADING = "PAYMENT_LOADING";
  static const STATUS_SUCCESSFUL = "PAYMENT_SUCCESSFUL";
  static const STATUS_PENDING = "PAYMENT_PENDING";
  static const STATUS_FAILED = "PAYMENT_FAILED";
  static const STATUS_CHECKSUM_FAILED = "PAYMENT_CHECKSUM_FAILED";

  static const RAZOR_PAY_KEY = "rzp_live_nmhaKSgCVmrcyV";

  static const PAYLOAD_SECRET_KEY1 =
      "b02c373cfd8d59a3bace570a9be6555c1acbbf8de46a93d6f1bf0134551379f1";
  static const PAYLOAD_SECRET_IV1 = "9979b603331797b9084e91ee67ba40ee";
  static const SIGNATURE_KEY = "9byRYRh5^%D\$W_aAl7*!l*3HXN1l2J^&";

  static const PAYLOAD_SECRET_KEY1_B =
      "1011000000101100001101110011110011111101100011010101100110100011101110101100111001010111000010101001101111100110010101010101110000011010110010111011111110001101111001000110101010010011110101101111000110111111000000010011010001010101000100110111100111110001";
  static const PAYLOAD_SECRET_IV1_B =
      "10011001011110011011011000000011001100110001011110010111101110010000100001001110100100011110111001100111101110100100000011101110";
  // static const SIGNATURE_KEY='9byRYRh5^%D\$W_aAl7*!l*3HXN1l2J^&';
  static const DEFAULT_IMAGE =
      "https://assets.dailymoo.in/logo/dm-logo-50px.png";

    static String getAppVersion() {
        if (Platform.isAndroid) {
            return ANDROID_CURRENT_VERSION;
        }
        if (Platform.isIOS) {
            return IOS_CURRENT_VERSION;
        }
        return '';
    }
    static int getAppVersionNum() {
        if (Platform.isAndroid) {
            return ANDROID_CURRENT_VERSION_NUM;
        }
        if (Platform.isIOS) {
            return IOS_CURRENT_VERSION_NUM;
        }
        return 0;
    }
}

enum AppState { Idle, Busy }
