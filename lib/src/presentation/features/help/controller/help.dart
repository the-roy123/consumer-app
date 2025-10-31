import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/addresscheck_mode.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/faq_model.dart';
import 'package:dailymoo/src/infrastructure/repositories/help.dart';
import 'package:dailymoo/src/infrastructure/repositories/profile.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';

class HelpController extends BaseController {
  List<FaqModel> _faqModel = [];
  List<FaqModel> get faqModel => _faqModel;
  int? _productId;
  int? get productId => _productId;
  String? _customerNumber = "";
  String? get customerNumber => _customerNumber;

  String? _ccnumber = "";
  String? get ccnumber => _ccnumber;

  String? _ccurl = "";
  String? get ccurl => _ccurl;

  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();

  initValue() {
    _faqModel = [];
    _ccnumber = "";
    _ccurl = "";
    _customerNumber = "";
    _productId;
    notifyListeners();
  }

  Future<void> getFaq() async {
    try {
      setAppState(AppState.Busy);
      //showLoading();
      Either<ApiError, List<FaqModel>> _response =
          await HelpImplementation().getFrequentQuestion();
      _response.fold(
        (error) => debugPrint(error.message),
        (faq) => _faqModel = faq,
      );
      setAppState(AppState.Idle);
      //closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      //closeLoading();
    }
  }

  Future<void> getSharedPref() async {
    try {
      setAppState(AppState.Busy);
      //showLoading();
      _ccnumber = await _sharedPreferencesService
          .getString(SpConstants.CC_NUMBER, defaultValue: "+917894409550");
      _ccurl = await _sharedPreferencesService.getString(SpConstants.CC_URL,
          defaultValue: "");
      setAppState(AppState.Idle);
      //closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      //closeLoading();
    }
  }

  Future<void> checkData() async {
    try {
      final ProfileRepository _repo = ProfileImplementation();
      Either<ApiError, AddressConfigModel> _checkAddress =
          await _repo.checkAddress();

      _checkAddress.fold(
        (error) {
          // handle error
          print("Error: ${error.message}");
        },
        (data) async {
          if (data.response != null) {
            _productId = data.response!.productId;
            _customerNumber = data.response!.customerNumber;
            notifyListeners();
            print("Product ID: $_productId");
            print("Customer No: $_customerNumber");
          } else {
            print("Response is null");
          }
        },
      );
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
    }
  }
}
