import 'dart:io';

import 'package:clevertap_plugin/clevertap_plugin.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/shared/appnavigator.dart';
import 'package:flutter/services.dart';
import 'package:flutter_branch_sdk/flutter_branch_sdk.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BranchServices {
  Future<void> init() async {
    // FlutterBranchSdk.validateSDKIntegration();
    if (Platform.isIOS) {
      AppTrackingStatus status =
          await FlutterBranchSdk.requestTrackingAuthorization();
      if (status != AppTrackingStatus.authorized) {
  FlutterBranchSdk.setConsumerProtectionAttributionLevel(BranchAttributionLevel.NONE);
  await CleverTapPlugin.setOptOut(true);
  
        // CleverTapPlugin.enableDeviceNetworkInfoReporting(false);
      }
    } else {
  FlutterBranchSdk.setConsumerProtectionAttributionLevel(BranchAttributionLevel.NONE);
    }
    String? attributionID = '';
    // await CleverTapPlugin.profileGetCleverTapAttributionIdentifier();
    FlutterBranchSdk.setRequestMetadata(
        "\$clevertap_attribution_id", attributionID);
  }

  //log evenet
  static logEvent(
      {required String name, Map<dynamic, dynamic>? eventValue}) async {
    try {
      BranchEvent eventCustom = BranchEvent.customEvent('$name');
      eventValue?.forEach((key, value) {
        // Convert key and value to strings
        String customKey = '$key';
        String customValue = '$value';

        eventCustom.addCustomData(customKey, customValue);
      });
      FlutterBranchSdk.trackContentWithoutBuo(branchEvent: eventCustom);
    } on Exception catch (e) {
      print(e);
    }
  }

  //branch app link
  void initAppLink() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();

    final SharedPreferencesService _sharedPreferencesService =
        getIt<SharedPreferencesService>();
    FlutterBranchSdk.listSession().listen((data) async {
      //deep link handeler
      if (data.containsKey("+non_branch_link")) {
        var rawValue = data["+non_branch_link"];
        if (rawValue.contains("goto=")) {
          String path = rawValue.split("goto=").last;
          if (path.contains("/")) {
            int productId = int.tryParse(path.split('/').last) ?? 1;
            Get.offAll(() => AppNavigator(
                  url: "/${path.split('/').first}",
                  args: productId,
                ));
          } else {
            Get.offAll(() => AppNavigator(url: "/$path"));
          }
        }
      }
      if (data.containsKey('+clicked_branch_link') &&
          data['+clicked_branch_link'] == true) {
        if (data.containsKey('refcode')) {
          String? refcode = data['refcode'];
          await preferences.setString("refcode", refcode!);
        }
        if (data.containsKey('refname')) {
          String? refname = data['refname'];
          await preferences.setString("refname", refname!);
        }

        if (data.containsKey('isQrCode')) {
          String? isQrCode = data['isQrCode'];
          await _sharedPreferencesService.setString(
              SpConstants.IS_QR_CODE, isQrCode!);
        }
        if (data.containsKey('offer_name')) {
          String? offerName = data['offer_name'];
          await _sharedPreferencesService.setString("offerName", offerName!);
        }
      }
    }, onError: (error) {
      PlatformException platformException = error as PlatformException;
      print(
          'InitSession error: ${platformException.code} - ${platformException.message}');
    });
  }

  void requestATTTracking() async {
    AppTrackingStatus status;
    status = await FlutterBranchSdk.requestTrackingAuthorization();
    print(status);

    status = await FlutterBranchSdk.getTrackingAuthorizationStatus();
    print(status);

    final uuid = await FlutterBranchSdk.getAdvertisingIdentifier();
    print(uuid);
  }
}
