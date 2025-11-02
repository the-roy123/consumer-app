import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/app_events.dart';
import 'package:dailymoo/src/core/appeventhandler.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/address_model.dart';
import 'package:dailymoo/src/infrastructure/models/addresscheck_mode.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/repositories/profile.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


enum AddressFormAction {
    add('ADD'),
    edit('EDIT');
    final String name;
    const AddressFormAction(this.name);
}

enum AddressTypes {
    home("Home", Icons.home),
    office("Office",  Icons.work),
    other("Other", Icons.location_on);

    final String label;
    final IconData icon;
    const AddressTypes(this.label, this.icon);
}

class AddressController extends BaseController {
    final SharedPreferencesService _sharedPreferencesService = getIt<SharedPreferencesService>();
    List<Address?> _addressList = [];
    List<Address?> get addressList => _addressList;

    late String _currentUserRegion;
    String get currentUserRegion => _currentUserRegion;

  String _label = "Home";
  String get label => _label;

  // LABEL _enlabel = LABEL.HOME;
  // LABEL get enlabel => _enlabel;

  List<String> _labelList = ["Home", "Work", "Other"];
  List<String> get labelList => _labelList;

  int _len = 0;
  int get len => _len;
  int? _productId;
  int? get productId => _productId;
  // PickResult? _pickResult;
  // PickResult? get pickResult => _pickResult;

  String _message = "";
  String get message => _message;

    void initValue() {
        _addressList = [];
        _label = "Home";
        _labelList = ["Home", "Work", "Other"];
        _len = 0;
        _message = "";
        _productId;
  }

  void initRegion() async {
    _currentUserRegion =
        (await _sharedPreferencesService.getString(SpConstants.ADDRESS))!;
  }

  updateMsg(String value) {
    _message = value;
    notifyListeners();
  }

  // updatePickResult(PickResult value) {
  //   _pickResult = value;
  //   notifyListeners();
  // }

    updatePickResult(value) {
    // _pickResult = value;
    // notifyListeners();
  }

  updateLen(int value) {
    _len = value;
    notifyListeners();
  }

  changeValue(int value) {
    _label = _labelList[value];
    notifyListeners();
  }

  updateEnLabel(String value) {
    // _enlabel = value;
    notifyListeners();
  }

  Future<String> deleteAddress({
    required String adid,
  }) async {
    String _result = "";
    try {
      setAppState(AppState.Busy);
      showLoading();
      var _response =
          await ProfileImplementation().deleteAddress(addressid: adid);
      _response.fold((error) => showToast(error.message), (status) {
        if (status == 'Deleted') {
          late Address? _toRemove;
          _addressList.forEach((element) {
            if (element?.id == adid) {
              _toRemove = element;
            }
          });
          _addressList.remove(_toRemove);
        }

        _result = status;
      });
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
    return _result;
  }

    Future<void> getAddress() async {
        try {
            _addressList = [];
            setAppState(AppState.Busy);
            // Either<ApiError, AddressModel> _response =
      //     await ProfileImplementation().getAddress();
      // _response.fold(
      //   (error) => debugPrint(error.message),
      //   (addresses) {
      //     _addressList = addresses.address!;
      //   },
      // );
      // setAppState(AppState.Idle);
      //closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      //closeLoading();
    }
  }

  // Future<void> checkData() async {
  //   try {
  //     final ProfileRepository _repo = ProfileImplementation();
  //     Either<ApiError, AddressConfigModel> _checkAddress =
  //         await _repo.checkAddress();

  //     _checkAddress.fold(
  //       (error) {
  //         // handle error
  //         print("Error: ${error.message}");
  //       },
  //       (data) async {
  //         if (data.response != null) {
  //           _productId = data.response!.productId;
  //           // _customerNumber = data.response!.customerNumber;
  //           notifyListeners();
  //           print("Product ID: $_productId");
  //           // print("Customer No: $_customerNumber");
  //         } else {
  //           print("Response is null");
  //         }
  //       },
  //     );
  //   } catch (e, stacktrace) {
  //     sendBugReport(error: e, stacktrace: stacktrace);
  //     setAppState(AppState.Idle);
  //   }
  // }

  Future<bool> saveAddress({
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
    bool _result = false;
    try {
      setAppState(AppState.Busy);
      showLoading();
      var _response = await ProfileImplementation().saveAddress(
        address: address,
        landmark: landmark,
        label: label,
        latitude: latitude,
        longitude: longitude,
        google: google,
        pincode: pincode,
        deliverCno: deliverCno,
        deliverTo: deliverTo,
        region: region,
        area: area,
        subarea: subarea,
        len: len,
      );
      _response.fold(
        (error) => showToast(error.message),
        (res) {
          AppEventHandler.sendEvent(eventName: AppEvents.ADDADDRESS_SUCCESS);
          if (res.status) {
            getAddress();
          }
          showToast(res.message);
          _result = res.status;
        },
      );
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
    return _result;
  }

  /// Fetches the regions list from API.
  void fetchRegions() async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      var _response = await ProfileImplementation().getRegions();
      _response.fold((error) {
        showToast(error.message);
      }, (result) {
        // if (!(regions.length > 1)) _regions.addAll(result);
        notifyListeners();
      });
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }
}
