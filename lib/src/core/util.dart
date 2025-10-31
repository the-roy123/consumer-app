import 'dart:convert';
import 'dart:typed_data';
import 'package:crypto/crypto.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:encrypt/encrypt.dart';
import 'package:convert/convert.dart';

class Utils {
  static String countryCodeToEmoji(String countryCode) {
    // 0x41 is Letter A
    // 0x1F1E6 is Regional Indicator Symbol Letter A
    // Example :
    // firstLetter U => 20 + 0x1F1E6
    // secondLetter S => 18 + 0x1F1E6
    // See: https://en.wikipedia.org/wiki/Regional_Indicator_Symbol
    final int firstLetter = countryCode.codeUnitAt(0) - 0x41 + 0x1F1E6;
    final int secondLetter = countryCode.codeUnitAt(1) - 0x41 + 0x1F1E6;
    return String.fromCharCode(firstLetter) + String.fromCharCode(secondLetter);
  }

  static bool isInteger(String? str) {
    if (str == null || str.isEmpty) {
      return false;
    }
    final number = int.tryParse(str);
    if (number == null) {
      return false;
    }
    return true;
  }

  static Uint8List hexToBytes(String hexString) {
    return Uint8List.fromList(hex.decode(hexString));
  }

  static String encrypt(String plaintext) {
    final String SECRET_KEY =
        "b02c373cfd8d59a3bace570a9be6555c1acbbf8de46a93d6f1bf0134551379f1";
    final String SECRET_IV = "9979b603331797b9084e91ee67ba40ee";
    final encrypter = Encrypter(AES(
        Key(Uint8List.fromList(hexToBytes(SECRET_KEY))),
        mode: AESMode.cbc));
    final encrypted = encrypter.encrypt(plaintext,
        iv: IV(Uint8List.fromList(hexToBytes(SECRET_IV))));
    return encrypted.base64;
  }

  static String createSignature(String payload, int timestamp, platform, appVersion) {
    final hmac = Hmac(sha256, utf8.encode(AppConstants.SIGNATURE_KEY));
    final digest = hmac.convert(utf8.encode('$timestamp$payload$platform$appVersion'));
    return base64.encode(digest.bytes);
  }


}
