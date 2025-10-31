import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/infrastructure/models/profile/wallet_balance.dart';
import 'package:dailymoo/src/infrastructure/repositories/wallet.dart';
import 'package:dailymoo/src/presentation/features/addmoney/ui/sdk_status.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';

class EasebuzzGateway {
  final String amount;
  final String orderId;

  final WalletBalance wallet;

  EasebuzzGateway({
    required this.amount,
    required this.orderId,
    required this.wallet,
  });

  Future<void> pay() async {
    var orderId = await WalletImplementation().getEasebuzzHashKey(
      amount: amount,
      orderId: this.orderId,
      cid: wallet.cid!,
    );
    orderId.fold(
      (error) => Fluttertoast.showToast(msg: error.message.toString()),
      (response) => _checkout(accessKey: response),
    );
  }

  Future<void> _checkout({required String accessKey}) async {
    MethodChannel _channel = MethodChannel('easebuzz');
    String payMode = "production";
    Object parameters = {"access_key": accessKey, "pay_mode": payMode};
    final paymentResponse =
        await _channel.invokeMethod("payWithEasebuzz", parameters);
    _handlePaymentResponse(paymentResponse['result']);
  }

  _handlePaymentResponse(String response) async {
    switch (response) {
      case "payment_successfull":
        await Get.to(
          () => PaymentStatusData(
            status: AppConstants.STATUS_SUCCESSFUL,
            orderId: orderId,
            message: 'Payment Successful',
            wonScratchCard: int.parse(amount) >= wallet.scratchAmount,
            success: true,
            doj: wallet.doj!,
            child: PaymentStatusScreen(),
          ),
        )?.then((v) => Get.back(result: 'Success'));
        break;
      case "payment_failed":
        _handlePaymentError("Payment Failed");
        break;
      case "txn_session_timeout":
        _handlePaymentError("Session Timeout");
        break;
      case "user_cancelled":
        _handlePaymentError("User Cancelled");
        break;
      default:
        _handlePaymentError("Payment Failed");
    }
  }

  _handlePaymentError(String message) async {
    await Get.to(
      () => PaymentStatusData(
        status: AppConstants.STATUS_FAILED,
        orderId: orderId,
        message: message,
        wonScratchCard: int.parse(amount) >= wallet.scratchAmount,
        success: false,
        doj: wallet.doj!,
        child: PaymentStatusScreen(),
      ),
    )?.then((v) => Get.back(result: 'Nope'));
  }
}
