import 'package:country_picker/country_picker.dart';
import 'package:dailymoo/src/infrastructure/models/addresscheck_mode.dart';
import 'package:dailymoo/src/infrastructure/repositories/profile.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:sms_autofill/sms_autofill.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/repositories/auth.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';

class PhoneAuthController extends BaseController {
  final SharedPreferencesService _preferencesService =
      getIt<SharedPreferencesService>();

  // RoundedLoadingButtonController _btnControllerNumber =
  //     new RoundedLoadingButtonController();
  // RoundedLoadingButtonController get btnctrl => _btnControllerNumber;

  bool _isAutoFill = false;
  bool get isAutoFill => _isAutoFill;

  SmsAutoFill _autoFill = SmsAutoFill();
  SmsAutoFill get autoFill => SmsAutoFill();

  String _hintText = "";
  String get hintText => _hintText;

  String _appSignature = "";
  String get appSignature => _appSignature;

  int _timer = 0;
  int get timer => _timer;

  String _selectedCountryCode = "IN";
  String get selectedCountryCode => _selectedCountryCode;

  String _selectedCountryPhonecode = "91";
  String get selectedCountryPhonecode => _selectedCountryPhonecode;

  String? _ccnumber = "";
  String? get ccnumber => _ccnumber;

  initValue() {
    _isAutoFill = false;
    _autoFill = SmsAutoFill();
    _hintText = "";
    _appSignature = "";
    _timer = 0;
    _selectedCountryCode = "IN";
    _selectedCountryPhonecode = "91";
    _ccnumber = "";
    notifyListeners();
  }

  onCountrySelect(Country? country) {
    if (country != null) {
      _selectedCountryCode = country.countryCode;
      _selectedCountryPhonecode = country.phoneCode;
    }
    notifyListeners();
  }

  updateTimer(int value) {
    _timer = value;
    notifyListeners();
  }

  launchUrl() async {
    await getSharedPref();
    String url = "tel:$_ccnumber";
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  launchEmail() async {
    Uri _emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'support.dailymoo@milkmantra.com',
      // queryParameters: {'subject': 'Example Subject & Symbols are allowed!'},
    );
    if (await canLaunch(_emailLaunchUri.toString())) {
      await launch(_emailLaunchUri.toString());
    } else {
      throw 'Could not launch $_emailLaunchUri';
    }
  }
AddressConfigModel? _addressConfig;
  getSharedPref() async {
    try {
      setAppState(AppState.Busy);
          final addressResult = await ProfileImplementation().checkAddress();
      // _ccnumber = await _preferencesService.getString(SpConstants.CC_NUMBER,
      //     defaultValue: "+917894409550");
       addressResult.fold(
      (error) async {
        _ccnumber = await _preferencesService.getString(
          SpConstants.CC_NUMBER,
          defaultValue: "+917894409550"
        );
      },
      (config) {
        _addressConfig = config;
        _ccnumber = config.response?.customerNumber =
            "+91${config.response?.customerNumber}";
            print('new no ${_ccnumber}');
      }
    );
      setAppState(AppState.Idle);
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
    }
  }

  Future<void> getHints() async {
    try {
      String? hint = await _autoFill.hint;
      if (hint!.isNotEmpty) {
        _isAutoFill = true;
        _hintText = hint.substring(3, hint.length);
      }
      notifyListeners();
    } catch (e) {
      print(e);
    }
  }

  Future<void> sendOTP({
    required String cno,
    required String action,
    required String signature,
    required String attempt,
  }) async {
    try {
      // setAppState(AppState.Busy);
      // showLoading();
      // Map<String, dynamic> props = {"cno": cno};
      // FirebaseAnalytics().logEvent(name: "OTP_Send");
      // CleverTapPlugin.recordEvent("Send OTP", props);
      // FirebaseAnalytics().logEvent(name: "Send_OTP");
      await _preferencesService.setString(SpConstants.CONTACT_NUMBER, cno);
      await AuthImplementation().sendOTP(
        cno: cno,
        action: action,
        signature: signature,
        attempt: attempt,
        countryCode: _selectedCountryPhonecode,
      );
      // setAppState(AppState.Idle);
      // closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      // setAppState(AppState.Idle);
      // closeLoading();
    }
  }

  Future<String> askPhoneHint(
      {required String action, required String attempt}) async {
    try {
      setAppState(AppState.Busy);
      //showLoading();
      if (_hintText.isNotEmpty) {
        // _btnControllerNumber.start();
        // FirebaseAnalytics().logEvent(name: "Autofill_Phone");
        // FacebookAppEvents().logEvent(name: "Autofill_Phone");
        String number;
        if (_hintText.length > 10) {
          number = _hintText.substring(3);
        } else {
          number = _hintText;
        }
        var generatedSignature = await _autoFill.getAppSignature;
        await sendOTP(
          cno: number,
          action: action,
          signature: generatedSignature,
          attempt: attempt,
        );
        // _btnControllerNumber.reset();
      }
      setAppState(AppState.Idle);
      //closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      //closeLoading();
    }
    return _hintText;
  }
}
