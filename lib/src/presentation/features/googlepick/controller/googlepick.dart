import 'dart:io';

import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:flutter/widgets.dart';
import 'package:location/location.dart';

class GooglePickController extends BaseController {
  bool _serviceEnabled = false;
  bool get serviceEnabled => _serviceEnabled;

  Location _location = Location();
  Location get location => _location;

  LatLng? _init;
  LatLng? get init => _init;

  LocationData? _userLocation;
  LocationData? get userLocation => _userLocation;

  PermissionStatus? _permissionGranted;
  PermissionStatus? permissionStatus;

  initValue() {
    _serviceEnabled = false;
    _location = Location();
    // _init = LatLng(20.351141085002883, 85.8254376937588);
    notifyListeners();
  }

  setInit(LatLng value) {
    _init = value;
    // notifyListeners();
  }

  getLocationInformation() async {
    _userLocation = await location.getLocation();
    // _init = LatLng(_userLocation!.latitude!, _userLocation!.longitude!);
  }

  getLocationPermission({
    required BuildContext context,
    required Future<void> showEnableAdvice(BuildContext context),
    required Future<void> showPermissionAdvice(BuildContext context),
    required double lat,
    required double lng,
  }) async {
    _permissionGranted = await location.hasPermission();
    if (_permissionGranted == PermissionStatus.denied ||
        _permissionGranted == PermissionStatus.deniedForever) {
      if (Platform.isAndroid) {
        _permissionGranted = await location.requestPermission();
        permissionStatus = _permissionGranted;
        if (_permissionGranted == PermissionStatus.granted) {
          await getLocationInformation();
        } else {
          // CleverTapPlugin.recordEvent(
          //     "Location Permission Denied", {"reason": "Denied by user"});
          if (lat != 0 || lng != 0) {
            // _init = LatLng(lat, lng);
            return;
          } else {
            // _init = LatLng(20.351141085002883, 85.8254376937588);
            return;
          }
        }
      } else {
        _permissionGranted = await location.requestPermission();
        permissionStatus = _permissionGranted;
        if (_permissionGranted != PermissionStatus.granted)
          await showPermissionAdvice(context);
        _permissionGranted = await location.hasPermission();
        if (_permissionGranted == PermissionStatus.granted) {
          await getLocationInformation();
        } else {
          if (lat != 0 || lng != 0) {
            // _init = LatLng(lat, lng);
            return;
          } else {
            // _init = LatLng(20.351141085002883, 85.8254376937588);
            return;
          }
        }
      }
    } else {
      permissionStatus = _permissionGranted;
      await getLocationInformation();
      return;
    }
  }

  Future<void> getLocation({
    required BuildContext context,
    required Future<void> showEnableAdvice(BuildContext context),
    required Future<void> showPermissionAdvice(BuildContext context),
    required double lat,
    required double lng,
  }) async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      _serviceEnabled = await _location.serviceEnabled();
      // if (!_serviceEnabled) {
      //   if (Platform.isAndroid) {
      //     _serviceEnabled = await location.requestService();
      //     if (!_serviceEnabled) {
      //       if (lat != 0 || lng != 0) {
      //         _init = LatLng(lat, lng);
      //         return;
      //       } else {
      //         _init = LatLng(20.351141085002883, 85.8254376937588);
      //         return;
      //       }
      //     } else {
      //       await getLocationPermission(
      //         lat: lat,
      //         context: context,
      //         lng: lng,
      //         showEnableAdvice: showEnableAdvice,
      //         showPermissionAdvice: showPermissionAdvice,
      //       );
      //     }
      //   } else {
      //     await showEnableAdvice(context);
      //     _serviceEnabled = await location.serviceEnabled();
      //     if (_serviceEnabled) {
      //       await getLocationPermission(
      //         lat: lat,
      //         context: context,
      //         lng: lng,
      //         showEnableAdvice: showEnableAdvice,
      //         showPermissionAdvice: showPermissionAdvice,
      //       );
      //     } else {
      //       // CleverTapPlugin.recordEvent(
      //       //     "Location Permission Denied", {"reason": "Denied by user"});
      //       if (lat != 0 || lng != 0) {
      //         _init = LatLng(lat, lng);
      //         return;
      //       } else {
      //         _init = LatLng(20.351141085002883, 85.8254376937588);
      //         return;
      //       }
      //     }
      //   }
      // } else {
      //   await getLocationPermission(
      //     context: context,
      //     showEnableAdvice: showEnableAdvice,
      //     showPermissionAdvice: showPermissionAdvice,
      //     lat: lat,
      //     lng: lng,
      //   );
      // }
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }
}

class LatLng {
}
