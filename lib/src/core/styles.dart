import 'package:dailymoo/src/core/app_color.dart';
import 'package:flutter/material.dart';

/// [AppTextStyle] class holds all the text styles used in the app.
/// If a text style is being used more than once anywhere in the app,
/// it should be present here.
class AppTextStyle {
  /// Text Style used for small text in page headers.
  /// font size: 22.0
  /// color: [AppColor.darkText]
  static TextStyle get smallHeader => const TextStyle(
        color: AppColor.darkText,
        fontSize: 20.0,
      );

  /// Text Style used for big text in page headers.
  /// font size: 26.0
  /// color: [AppColor.darkText]
  static TextStyle get bigHeader => const TextStyle(
        color: AppColor.darkText,
        fontSize: 24.0,
        fontWeight: FontWeight.bold,
      );

  /// Text style used for title texts throughout the app.
  /// font size: 16.0
  /// color: [AppColor.darkText]
  static TextStyle get title => const TextStyle(
        color: AppColor.darkText,
        fontSize: 16.0,
      );

  /// Text style used for subtitle texts throughout the app.
  /// font size: 12.0
  static TextStyle get subtitle => const TextStyle(
        fontSize: 12.0,
      );

  /// Text style used for body text throughout the app.
  /// font size: 22.0
  /// color: [Colors.black54]
  static TextStyle get body => const TextStyle(
        color: Colors.black54,
        fontSize: 18.0,
      );

  /// Text style used for body text which are all caps.
  /// font size: 14.0
  /// color: [Colors.white]
  /// letter spacing: 0.2
  /// weight: [FontWeight.bold]
  static TextStyle get capsText => const TextStyle(
        color: Colors.white,
        fontSize: 14.0,
        letterSpacing: 0.2,
        fontWeight: FontWeight.bold,
      );
}
