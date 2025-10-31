// import 'package:cashfree_pg/cashfree_pg.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/app_events.dart';
import 'package:dailymoo/src/core/appeventhandler.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/infrastructure/models/transaction_status.dart';
import 'package:dailymoo/src/infrastructure/repositories/wallet.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/features/wallet/ui/cf_status.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_cashfree_pg_sdk/api/cferrorresponse/cferrorresponse.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpayment/cfwebcheckoutpayment.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpaymentgateway/cfpaymentgatewayservice.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfsession/cfsession.dart';
import 'package:flutter_cashfree_pg_sdk/api/cftheme/cftheme.dart';
import 'package:flutter_cashfree_pg_sdk/utils/cfenums.dart';
import 'package:flutter_cashfree_pg_sdk/utils/cfexceptions.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';

/// This class holds the required data for Cashfree transacations and exposes
/// methods to handle the transactions.
class CashFreeGateway {
  /// Constructor for CashFreeGateway class.
  var cfPaymentGatewayService = CFPaymentGatewayService();
  CFEnvironment environment = AppConstants.ENV == 'PROD' ? CFEnvironment.PRODUCTION : CFEnvironment.SANDBOX;
  final ApiService _apiService = getIt<ApiService>();
  CashFreeGateway(
      {required this.appId,
      required this.customerEmail,
      required this.customerPhone,
      required this.orderAmount,
      required this.orderId,
      required this.selectedGateway,
      required this.doj,
      this.color1 = '#5C9D04',
      this.color2 = '#FFFFFF',
      this.customerName,
      this.notifyUrl = "",
      this.orderCurrency = "INR",
      this.orderNote,
      this.stage = "PROD",
      this.scratchAmount = 0}) {
    cfPaymentGatewayService.setCallback(verifyPayment, onError);
  }

  final String color1;
  final String color2;

  /// Email of the customer.
  final String customerEmail;

  /// Currency for the transaction.
  final String orderCurrency;

  /// Whether to cal
  final String stage;
  final String? appId;
  final String? customerName;
  final String? customerPhone;
  final String? notifyUrl;
  final String? orderAmount;
  final String? orderId;
  final String? orderNote;
  final String? doj;
  String tokenData = '';
  final String selectedGateway;
  final int? scratchAmount;

  void verifyPayment(String orderId) async {
    Map<String, dynamic> r = {
      'msg': 'Payment Succesfull',
      'details': orderAmount,
      'channel': 'Cashfree'
    };
    AppEventHandler.sendEvent(
      eventName: AppEvents.PAYMENT_SUCCESS,
      eventValue: r,
    );
    bool wonScratchCard = int.parse(orderAmount!) >= scratchAmount!;

    CfResultStatus result = CfResultStatus(
        txStatus: "SUCCESS",
        orderId: orderId,
        txTime: DateTime.now().toString(),
        orderAmount: orderAmount,
        doj: doj,
        wonScratchCard: wonScratchCard,
        txMsg: 'Payment Successful');

    await Get.to(CashfreeStatus(result: result))?.then((v) {
      if (v == 'Success') {
        Get.back(
          result: 'Success',
        );
      }
    });
  }

  void onError(CFErrorResponse errorResponse, String orderId) async {
    CfResultStatus result = CfResultStatus(
      txStatus: "FAILED",
      orderId: orderId,
      txTime: DateTime.now().toString(),
      orderAmount: orderAmount,
      txMsg: 'Payment Failed',
    );

    await Get.to(CashfreeStatus(result: result))?.then((v) {
      Get.back(result: v);
    });
    AppEventHandler.sendEvent(
      eventName: AppEvents.ADDMONEY_INITIATE_FAILED,
    );
    Fluttertoast.showToast(msg: 'Something went wrong');
  }

  Future<void> pay() async {
    if (orderAmount != "0") {
      var tokenResponse = await WalletImplementation()
          .getCashFreeToken(oid: orderId!, amount: orderAmount!, coupon: '');
      tokenResponse.fold(
        (error) => Fluttertoast.showToast(msg: error.message.toString()),
        (response) {
          tokenData = response.paymentSessionId!;
        },
      );

      if (tokenData.isNotEmpty) {
        await webCheckout();
      } else {
        Fluttertoast.showToast(msg: 'Something went wrong');
      }
    } else {
      Fluttertoast.showToast(msg: 'Please enter amount');
    }
  }

  webCheckout() async {
    try {
      var session = createSession();
      var theme = CFThemeBuilder()
          .setNavigationBarBackgroundColorColor("#5C9D04")
          .setNavigationBarTextColor("#ffffff")
          .setButtonBackgroundColor("#5C9D04")
          .build();

      var cfWebCheckout = CFWebCheckoutPaymentBuilder()
          .setSession(session!)
          .setTheme(theme)
          .build();
      cfPaymentGatewayService.doPayment(cfWebCheckout);
    } on CFException catch (e, stackTrace) {
      print(e.message);
      _apiService.sendErrorReport(error: e, stackTrace: stackTrace);
      AppEventHandler.sendEvent(
        eventName: AppEvents.ADDMONEY_INITIATE_FAILED,
      );
      Fluttertoast.showToast(msg: 'Something went wrong');
    }
  }

  CFSession? createSession() {
    try {
      var session = CFSessionBuilder()
          .setEnvironment(environment)
          .setOrderId(orderId.toString())
          .setPaymentSessionId(tokenData)
          .build();
      return session;
    } on CFException catch (e, stackTrace) {
      AppEventHandler.sendEvent(
        eventName: AppEvents.ADDMONEY_INITIATE_FAILED,
      );
      _apiService.sendErrorReport(error: e, stackTrace: stackTrace);
      Fluttertoast.showToast(msg: 'Something went wrong');
    }
    return null;
  }
}
