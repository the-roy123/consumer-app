import 'dart:async';
import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class SpConstants {
  static const String IS_VERIFIED = 'isVerified';
  static const String APP_VERSION = 'appVer';
  static const String NEW_INTRO_USER = 'newIntroUser';
  static const String ACCESS_TOKEN = 'at';
  static const String DATE = 'date';
  static const String PRODUCT_REFRESH = 'productRefresh';
  static const String ADDRESS = 'addr';
  static const String ADDRESS_ID = 'addrid';
  static const String CUTOFF = 'cutoff';
  static const String DONT_SHOW_UPDATE = 'Dont Show Update';
  static const String CONTACT_NUMBER = 'cno';
  static const String NAME = 'name';
  static const String TEMP_ACCESS_TOKEN = 'tat';
  static const String REFERAL_NAME = 'refname';
  static const String REFERAL_CODE = 'refcode';
  static const String OLD_USER = 'oldUser';
  static const String NEVERSHOW = 'never-show';
  static const String REVIEWED = 'reviewed';
  static const String LATERDATE = 'later-date';
  static const String CC_NUMBER = 'ccNumber';
  static const String CC_URL = 'ccUrl';
  static const String LAST_PRODUCT_UPDATE = 'productLastUpdated';
  static const String LATEST_PRODUCT_UPDATE = 'latestProductUpdate';
  static const String UPDATE_PRODUCT = 'updateProduct';

  static const String CUSTOMER_TYPE = 'CustomerType';
  static const String IS_QR_CODE = 'isQrCode';
}

@injectable
class SharedPreferencesService {
  Future<bool> clearData() async {
    return _sharedPreferences!.clear();
  }

  final SharedPreferences? _sharedPreferences;
  SharedPreferencesService(this._sharedPreferences);

  Future<bool?> getBool(String key, {bool? defaultValue}) async {
    return _sharedPreferences!.getBool(key) ?? defaultValue;
  }

  Future setBool(String key, bool value) async {
    return _sharedPreferences!.setBool(key, value);
  }

  Future<int> getInt(String key, {int defaultValue = 0}) async {
    return _sharedPreferences!.getInt(key) ?? defaultValue;
  }

  Future setInt(String key, int value) async {
    return _sharedPreferences!.setInt(key, value);
  }

  Future<String?> getString(String key, {String? defaultValue}) async {
    return _sharedPreferences!.getString(key) ?? defaultValue;
  }

  Future setString(String key, String value) async {
    return _sharedPreferences!.setString(key, value);
  }

  Future<Map<String, dynamic>?> getMap(String key,
      {Map<String, dynamic>? defaultValue}) async {
    return json.decode(_sharedPreferences!.getString(key)!) ?? defaultValue;
  }

  Future setMap(String key, Map<String, dynamic> value) async {
    return _sharedPreferences!.setString(key, jsonEncode(value));
  }

  Future<double> getDouble(String key, {double defaultValue = 0.0}) async {
    return _sharedPreferences!.getDouble(key) ?? defaultValue;
  }

  Future setDouble(String key, double value) async {
    return _sharedPreferences!.setDouble(key, value);
  }
}
