import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/address_model.dart';
import 'package:dailymoo/src/infrastructure/repositories/profile.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:flutter/foundation.dart';

class AddressListController extends BaseController {
  final SharedPreferencesService _preferencesService =
      getIt<SharedPreferencesService>();

  String _selectedRegion = "";
  String get selectedRegion => _selectedRegion;
  int? _productId;
  int? get productId => _productId;

  initValue() {
    _selectedRegion = "";
    _productId;
    // checkData();
    notifyListeners();
  }

  Future<void> getSelectedRegion() async {
    try {
      setAppState(AppState.Busy);
      _selectedRegion = (await _preferencesService
          .getString(SpConstants.ADDRESS, defaultValue: ""))!;
      setAppState(AppState.Idle);
    } catch (e) {
      print(e);
      setAppState(AppState.Idle);
    }
  }

  Future<AddressModel> getAddress({required String pid}) async {
    AddressModel _address = AddressModel(address: []);
    try {
      // await checkData();
      var _response =
          await ProfileImplementation().getAddress(pid: productId.toString());
      _response.fold(
        (error) => debugPrint(error.message),
        (model) => _address = model,
      );
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
    }
    return _address;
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
}
