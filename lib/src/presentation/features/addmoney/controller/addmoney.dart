import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/coupons.dart';
import 'package:dailymoo/src/infrastructure/models/offers.dart';
import 'package:dailymoo/src/infrastructure/models/profile/wallet_balance.dart';
import 'package:dailymoo/src/infrastructure/repositories/offer.dart';
import 'package:dailymoo/src/infrastructure/repositories/wallet.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/features/addmoney/controller/cashfree_gateway.dart';
import 'package:dailymoo/src/presentation/features/addmoney/controller/easebuzz_gateway.dart';
import 'package:dailymoo/src/presentation/features/addmoney/controller/razorpay_gateway.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:flutter/widgets.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';

class AddMoneyController extends BaseController {
  Offers _offers = Offers(offers: []);
  Offers get offers => _offers;
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();
  bool _isWalletLoading = true;
  bool get isWalletLoading => _isWalletLoading;
  TextEditingController textFieldController = TextEditingController();
  TextEditingController couponController = TextEditingController();
  int _topUpAmount = 0;
  // RoundedLoadingButtonController _buttonController =
  //     RoundedLoadingButtonController();
  bool isDisabled = true;
  String _cid = '';
  String _oid = '';
  // late WalletBalance _wallet;
  WalletBalance _wallet = WalletBalance(
    activeGateway: [],
    chip: [],
    discounts: [],
    gatewayDesc: [],
    logo: [],
  );
  void reset() {
    _wallet = WalletBalance(
      activeGateway: [],
      chip: [],
      discounts: [],
      gatewayDesc: [],
      logo: [],
    );
    _activeGateways = [];
    _selectedGateway = '';
    _cid = '';
    _oid = '';
    textFieldController.clear();
    couponController.clear();
    _topUpAmount = 0;
    appliedCoupon = '';
    couponMessage = '';
    couponValidity = '';
    coupApplied = false;
    selected = 10;
    isDisabled = true;
    notifyListeners();
  }

  Future<void> fetchWalletData() async {
    reset();
    String? _regionId =
        await _sharedPreferencesService.getString(SpConstants.ADDRESS_ID);
    try {
      showLoading();
      var response = await WalletImplementation().getWallet();

      response.fold(
        (error) {
          debugPrint('Wallet Error: ${error.message}');
          showToast(error.message);
        },
        (walletData) {
          _wallet = walletData;
          _cid = walletData.cid ?? '';
          _activeGateways = _wallet.activeGateway;
          notifyListeners();
        },
      );
    } catch (e) {
      debugPrint('Error fetching wallet: $e');
    } finally {
      closeLoading();
      setAppState(AppState.Idle);
    }
  }

  String status = '';
  String _selectedGateway = '';
  String couponMessage = '';
  String appliedCoupon = '';
  String couponValidity = '';
  Coupons coup = Coupons();
  bool isLower = false;
  bool coupApplied = false;
  int selected = 10;
  List<String?>? _activeGateways;

  String get selectedGateway => _selectedGateway;
  // RoundedLoadingButtonController get buttonController => _buttonController;
  int get topUpAmount => _topUpAmount;
  int? get activeGatewaysLength => _activeGateways?.length;
  String get cid => _cid;

  WalletBalance get wallet => _wallet;

  // void initialise({
  //   required String cid,
  //   required String oid,
  //   required String mid,
  //   required WalletBalance wallet,
  // }) {
  //   _cid = cid;
  //   _oid = oid;
  //   _mid = mid;
  //   _wallet = wallet;
  //   _activeGateways = wallet.activeGateway;
  //   _selectedGateway = _activeGateways![0]!;
  //   notifyListeners();
  // }
  void initialise({
    required String cid,
    required String oid,
    required WalletBalance wallet,
  }) {
    _cid = cid;
    _oid = oid;
    _wallet = wallet;
    _activeGateways = wallet.activeGateway;

    if (_activeGateways != null && _activeGateways!.isNotEmpty) {
      _selectedGateway = _activeGateways![0]!;
    }
    print('Controller CID after set: $_cid');
    notifyListeners();
  }

  Future<void> getOffers() async {
    setAppState(AppState.Busy);
    showLoading();
    if (_wallet.activeGateway!.isEmpty) {
      var _response = await WalletImplementation().getWallet();
      _response.fold(
        (error) => debugPrint(error.message),
        (wallet) => _wallet = wallet,
      );
    }
    if (_offers.offers!.isEmpty) {
      var _offerResponse = await OfferImplementation().getOffers();
      _offerResponse.fold(
        (error) => debugPrint(error.message),
        (offer) => _offers = offer,
      );
    }
    notifyListeners();
    closeLoading();
    setAppState(AppState.Idle);
  }

  void setTopUpAmount(int topUpAmount) {
    _topUpAmount = topUpAmount;
    notifyListeners();
  }

  void setSelectedGateway(int index) {
    print('index values $index');
    _selectedGateway = _activeGateways![index]!;
    notifyListeners();
    print('Selected $_selectedGateway');
  }

  bool isGatewaySelected(int index) {
    return _selectedGateway == _activeGateways![index]!;
  }

  Future<void> cashFreePay(String oid) async {
    print(' Cashfree Pay called with oid: $oid');
    _oid = oid;

    try {
      print(' Creating CashFreeGateway instance...');
      final cashfree = CashFreeGateway(
        orderAmount: _topUpAmount.round().toString(),
        customerEmail: _wallet.email!,
        appId: _wallet.cashfreeAppId,
        selectedGateway: selectedGateway,
        customerPhone: _wallet.cno,
        orderId: _oid,
        scratchAmount: wallet.scratchAmount,
        doj: wallet.doj!,
      );

      print(' CashFreeGateway initialized with:');
      print('    Amount: ${_topUpAmount.round()}');
      print('    Email: ${_wallet.email}');
      print('    Phone: ${_wallet.cno}');
      print('    App ID: ${_wallet.cashfreeAppId}');
      print('    Order ID: $_oid');
      print('    Selected Gateway: $selectedGateway');

      print(' Initiating Cashfree SDK Payment...');
      await cashfree.pay();

      print(' Cashfree SDK finished execution');
    } catch (e, st) {
      print(' Exception during Cashfree payment: $e');
      print(' Stacktrace: $st');
    } finally {
      print(' Resetting button and clearing text input');
      // _buttonController.reset();
      textFieldController.clear();
    }
  }

  final bool _isStaging = false;

  Future<void> paywithRazorpay(String oid) async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      final razorpay = RazorpayGateway(
        amount: _topUpAmount.round().toString(),
        wallet: _wallet,
        orderId: oid,
      );
      // This will open Razorpay payment screen
      await razorpay.pay();
    } catch (e) {
      print('Razorpay payment error: $e');
      showToast('Payment failed');
    } finally {
      setAppState(AppState.Idle);
      closeLoading();
      // _buttonController.reset();
      textFieldController.clear();
    }
  }

  Future<void> paywithEasebuzz(String oid) async {
    final razorpay = EasebuzzGateway(
      amount: _topUpAmount.round().toString(),
      wallet: _wallet,
      orderId: oid,
    );
    await razorpay.pay();
    // _buttonController.reset();
    textFieldController.clear();
  }

  Future<int> getServiceStatus() async {
    setAppState(AppState.Busy);
    showLoading();
    int _result = 0;
    try {
      var _response = await WalletImplementation().getServisableStatus();
      _response.fold(
        (error) => debugPrint(error.message),
        (status) {
          print('result ${_result}');
          _result = status;
          print('result ${_result}');
          //if no address added navigate to add address 1
          // if address not servisable show toast 2
          //else process to proceed to payment 3
        },
      );
      closeLoading();
      setAppState(AppState.Idle);
    } catch (e, stackTrace) {
      closeLoading();
      setAppState(AppState.Idle);
      sendBugReport(error: e, stacktrace: stackTrace);
    }
    return _result;
  }
}
