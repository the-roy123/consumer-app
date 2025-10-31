import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/infrastructure/models/coupons.dart';
import 'package:dailymoo/src/infrastructure/models/profile/wallet_balance.dart';
import 'package:dailymoo/src/infrastructure/repositories/offer.dart';
import 'package:dailymoo/src/infrastructure/repositories/wallet.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';

class CashFreeWalletController extends BaseController {
  WalletBalance _walletBalance = WalletBalance(
    activeGateway: [],
    chip: [],
    discounts: [],
    gatewayDesc: [],
    logo: [],
  );
  WalletBalance get walletBalance => _walletBalance;

  Future<void> getWalletBalance() async {
    try {
      setAppState(AppState.Busy);
      showLoading();

      var response = await WalletImplementation().getWallet();
      response.fold(
        (error) => showToast(error.message),
        (walletBalance) => _walletBalance = walletBalance,
      );
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stackTrace) {
      sendBugReport(error: e, stacktrace: stackTrace);
    }
  }

  Future<Coupons> getCoupons({
    required String coupon,
    required String amount,
  }) async {
    Coupons _result = Coupons();
    try {
      var response =
          await OfferImplementation().getCoupon(coupon: coupon, amount: amount);
      response.fold(
        (error) => showToast(error.message),
        (coupons) => _result = coupons,
      );
    } catch (e, stackTrace) {
      sendBugReport(error: e, stacktrace: stackTrace);
    }
    return _result;
  }
}
