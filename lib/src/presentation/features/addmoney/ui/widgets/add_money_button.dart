// import 'package:dailymoo/src/core/app_color.dart';
// import 'package:dailymoo/src/core/app_events.dart';
// import 'package:dailymoo/src/core/appeventhandler.dart';
// import 'package:dailymoo/src/presentation/features/addmoney/controller/addmoney.dart';
// import 'package:dough/dough.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';

// class AddMoneyButton extends StatelessWidget {
//   const AddMoneyButton({Key? key, required this.controller}) : super(key: key);

//   final AddMoneyController controller;

//   @override
//   Widget build(BuildContext context) {
//     return PressableDough(
//       child: RoundedLoadingButton(
//         controller: controller.buttonController,
//         onPressed: () async {
//           controller
//               .setTopUpAmount(int.parse(controller.textFieldController.text));
//           if (((controller.wallet.activeGateway?.length ?? 0) > 0)) {
//             if (controller.topUpAmount != 0) {
//               var oid =
//                   'WT-${controller.cid}-${(int.parse(DateTime.now().millisecondsSinceEpoch.toString()) ~/ 1000).toInt()}';
//               AppEventHandler.sendEvent(
//                   eventName: AppEvents.ADDMONEY_INITITATED,
//                   eventValue: {
//                     "amount": "${controller.topUpAmount.round()}",
//                     "gateway": "$controller.selectedGateway",
//                     "coupon": "${controller.couponController.text}"
//                   });

//               if (controller.selectedGateway == "cashfree" ||
//                   controller.selectedGateway == "upi") {
//                 await controller.cashFreePay(oid);
//               } else {
//                 await controller.paytmPay(oid);
//               }
//             } else {
//               Fluttertoast.showToast(msg: "Enter Amount");
//               controller.buttonController.reset();
//             }
//           } else {
//             Fluttertoast.showToast(
//                 msg:
//                     "We're facing problems with payments. Please try again later.");
//             controller.buttonController.reset();
//           }
//         },
//         width: 400,
//         height: 60,
//         color: AppColor.primaryColor,
//         child: const Text(
//           "ADD TO WALLET",
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 16,
//           ),
//         ),
//       ),
//     );
//   }
// }
