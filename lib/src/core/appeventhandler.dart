import 'dart:io';

import 'package:clevertap_plugin/clevertap_plugin.dart';
import 'package:dailymoo/src/core/services/branch_service.dart';
import 'package:flutter_branch_sdk/flutter_branch_sdk.dart';

class AppEventHandler {
  static sendEvent(
      {required String eventName, Map<String, dynamic>? eventValue}) async {
    if (Platform.isIOS) {
      AppTrackingStatus status =
          await FlutterBranchSdk.getTrackingAuthorizationStatus();
      if (status == AppTrackingStatus.authorized) {
        // CleverTapPlugin.recordEvent(
        //   eventName,
        //   eventValue ?? {},
        // );
        BranchServices.logEvent(
          name: eventName,
          eventValue: eventValue ?? {},
        );
      } else {
  FlutterBranchSdk.setConsumerProtectionAttributionLevel(BranchAttributionLevel.NONE);
        // CleverTapPlugin.setOptOut(true);
      }
    } else {
      CleverTapPlugin.recordEvent(
        eventName,
        eventValue ?? {},
      );
      BranchServices.logEvent(
        name: eventName,
        eventValue: eventValue ?? {},
      );
    }
  }
}
