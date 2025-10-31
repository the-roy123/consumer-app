// import 'package:auto_size_text/auto_size_text.dart';
// import 'package:dailymoo/src/presentation/features/addmoney/ui/add_money_screen.dart';
// import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';

// import 'package:dough/dough.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart';
// import 'package:lottie/lottie.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';
// import 'package:velocity_x/velocity_x.dart';
// import 'package:get/get.dart';

// import 'package:dailymoo/src/core/app_color.dart';
// import 'package:dailymoo/src/presentation/features/basketcheckout/controller/basketcheckout.dart';

// class TotalCard extends StatelessWidget {
//   final DateTime startFrom;
//   final DateTime? endOn;
//   final RoundedLoadingButtonController buttonController;
//   final BasketCheckoutController controller;
//   final AnimationController animationController;
//   final String basketName;
//   const TotalCard({
//     required this.startFrom,
//     required this.buttonController,
//     required this.controller,
//     required this.animationController,
//     this.endOn,
//     required this.basketName,
//   });

//   Future<Widget?> subDialog(
//     BuildContext context,
//     String balance,
//     String message,
//   ) {
//     return showDialog(
//       barrierDismissible: false,
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Lottie.asset(
//                 (message.contains("already"))
//                     ? "assets/lottie/pending.json"
//                     : "assets/lottie/successful.json",
//                 height: 150,
//                 width: 150,
//                 controller: animationController,
//                 onLoaded: (composition) {
//                   // Configure the AnimationController with the duration of the
//                   // Lottie file and start the animation.
//                   animationController
//                     ..duration = composition.duration
//                     ..forward();
//                 },
//               ),
//               Text(
//                 message.contains("modify")
//                     ? "Modified!"
//                     : message.contains("done")
//                         ? "Done!"
//                         : message,
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: AppColor.darkText,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 18,
//                 ),
//               ),
//               20.heightBox,
//               (message.contains("already"))
//                   ? Center()
//                   : Text(
//                       "Your balance is $balance.",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         color: Colors.grey,
//                         fontSize: 18,
//                       ),
//                     ),
//               20.heightBox,
//               FlatButton(
//                 height: 40,
//                 minWidth: 80,
//                 color: AppColor.primaryColor,
//                 shape: new RoundedRectangleBorder(
//                   borderRadius: new BorderRadius.circular(
//                     10,
//                   ),
//                 ),
//                 onPressed: () {
//                   Get.offAll(() => GlobalNavBar());
//                 },
//                 child: Center(
//                   child: Text(
//                     "Okay",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Future<String?> alreadySubscribedDialog(
//       List<String?>? alreadyPids, BuildContext context) {
//     String name = "";
//     controller.allProducts.forEach((all) {
//       alreadyPids!.forEach((ps) {
//         if (ps == all.id) {
//           if (name.isEmpty) {
//             name += "${all.name}";
//           } else {
//             name += ", ${all.name}";
//           }
//         }
//       });
//     });
//     return showDialog<String>(
//       barrierDismissible: false,
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(
//               10,
//             ),
//           ),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Lottie.asset(
//                 "assets/lottie/pending.json",
//                 height: 150,
//                 width: 150,
//                 controller: animationController,
//                 onLoaded: (composition) {
//                   animationController
//                     ..duration = composition.duration
//                     ..forward();
//                 },
//               ),
//               RichText(
//                 text: TextSpan(
//                   text: "You have subscription for ",
//                   children: [
//                     TextSpan(
//                       text: "$name!",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: AppColor.primaryColor,
//                         fontSize: 14,
//                       ),
//                     )
//                   ],
//                   style: TextStyle(
//                     color: Colors.black54,
//                     fontSize: 14,
//                   ),
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               20.heightBox,
//               RichText(
//                 text: TextSpan(
//                   text: "You can ",
//                   children: [
//                     TextSpan(
//                       text: "skip ",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: AppColor.primaryColor,
//                         fontSize: 16,
//                       ),
//                     ),
//                     TextSpan(
//                       text: "or ",
//                       style: TextStyle(
//                         color: Colors.grey,
//                         fontSize: 14,
//                       ),
//                     ),
//                     TextSpan(
//                       text: "update",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: AppColor.primaryColor,
//                         fontSize: 16,
//                       ),
//                     ),
//                     TextSpan(
//                       text: " your existing subscription.",
//                       style: TextStyle(
//                         color: Colors.grey,
//                         fontSize: 14,
//                       ),
//                     )
//                   ],
//                   style: TextStyle(
//                     color: Colors.grey,
//                     fontSize: 14,
//                   ),
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               20.heightBox,
//               Row(
//                 children: [
//                   Expanded(
//                     child: FlatButton(
//                       height: 40,
//                       minWidth: 100,
//                       padding: EdgeInsets.zero,
//                       shape: new RoundedRectangleBorder(
//                         borderRadius: new BorderRadius.circular(
//                           10,
//                         ),
//                         side: BorderSide(
//                           color: AppColor.darkText,
//                           width: 1,
//                           style: BorderStyle.solid,
//                         ),
//                       ),
//                       onPressed: () {
//                         Navigator.of(context).pop("skip");
//                       },
//                       child: Center(
//                         child: Text(
//                           "Skip",
//                           style: TextStyle(
//                             color: AppColor.darkText,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     width: 10,
//                   ),
//                   Expanded(
//                     child: FlatButton(
//                       height: 40,
//                       minWidth: 100,
//                       padding: EdgeInsets.zero,
//                       color: AppColor.primaryColor,
//                       shape: new RoundedRectangleBorder(
//                         borderRadius: new BorderRadius.circular(
//                           10,
//                         ),
//                       ),
//                       onPressed: () {
//                         Navigator.of(context).pop("update");
//                       },
//                       child: Center(
//                         child: Text(
//                           "Update",
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Future<Widget?> minOrderDialog(BuildContext context) {
//     int bal =
//         (int.parse(controller.walletBalance.order!) + controller.totalSum);
//     int minBal =
//         (int.parse(controller.walletBalance.order!) + controller.totalSum) -
//             int.parse(controller.walletBalance.balance!);
//     return showDialog(
//       barrierDismissible: false,
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(
//               10,
//             ),
//           ),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Lottie.asset(
//                 "assets/lottie/pending.json",
//                 height: 150,
//                 width: 150,
//                 controller: animationController,
//                 onLoaded: (composition) {
//                   animationController
//                     ..duration = composition.duration
//                     ..forward();
//                 },
//               ),
//               Text(
//                 "Low Balance",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Colors.orangeAccent,
//                   fontSize: 16,
//                 ),
//               ),
//               8.heightBox,
//               Text(
//                 "You have existing subscription, kindly recharge!",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black54,
//                   fontSize: 14,
//                 ),
//               ),
//               RichText(
//                 text: TextSpan(
//                   text: "Minimum balance required for your next order is\n",
//                   children: [
//                     TextSpan(
//                       text: "₹ $bal",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: AppColor.primaryColor,
//                         fontSize: 16,
//                       ),
//                     ),
//                   ],
//                   style: GoogleFonts.poppins(
//                     textStyle: TextStyle(
//                       color: Colors.black54,
//                       fontSize: 14,
//                     ),
//                   ),
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               RichText(
//                 text: TextSpan(
//                   text: "Current Balance is ",
//                   children: [
//                     TextSpan(
//                       text: "₹ ${controller.walletBalance.balance}, ",
//                       style: GoogleFonts.poppins(
//                         textStyle: TextStyle(
//                           color: Colors.black54,
//                           fontSize: 14,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//                     TextSpan(
//                       text: "add ",
//                       style: GoogleFonts.poppins(
//                         textStyle: TextStyle(
//                           color: Colors.black54,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ),
//                     TextSpan(
//                       text: "₹ $minBal",
//                       style: GoogleFonts.poppins(
//                         textStyle: TextStyle(
//                           color: Colors.black54,
//                           fontSize: 14,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//                     TextSpan(
//                       text: " more to subscribe this basket",
//                       style: GoogleFonts.poppins(
//                         textStyle: TextStyle(
//                           color: Colors.black54,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ),
//                   ],
//                   style: GoogleFonts.poppins(
//                     textStyle: TextStyle(
//                       color: Colors.black54,
//                       fontSize: 14,
//                     ),
//                   ),
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               20.heightBox,
//               Row(
//                 children: [
//                   Expanded(
//                     child: FlatButton(
//                       height: 40,
//                       minWidth: 80,
//                       shape: new RoundedRectangleBorder(
//                         borderRadius: new BorderRadius.circular(
//                           10,
//                         ),
//                         side: BorderSide(
//                           width: 1,
//                           color: Colors.grey,
//                         ),
//                       ),
//                       onPressed: () {
//                         Navigator.of(context).pop();
//                       },
//                       child: Center(
//                         child: Text(
//                           "Cancel",
//                           style: TextStyle(
//                             color: Colors.black54,
//                             fontSize: 16,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     width: 16,
//                   ),
//                   Expanded(
//                     child: FlatButton(
//                       height: 40,
//                       minWidth: 80,
//                       color: AppColor.primaryColor,
//                       shape: new RoundedRectangleBorder(
//                         borderRadius: new BorderRadius.circular(
//                           10,
//                         ),
//                       ),
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => AddMoneyScreen(
//                               wallet: controller.walletBalance,
//                             ),
//                           ),
//                         ).then((v) async {
//                           Navigator.of(context).pop();
//                           await controller.getWallet();
//                         });
//                       },
//                       child: Center(
//                         child: Text(
//                           "Add",
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 16,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Future<Widget?> warnDialog(BuildContext context) {
//     int bal = controller.totalSum + int.parse(controller.walletBalance.order!);
//     return showDialog(
//       barrierDismissible: false,
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(
//               10,
//             ),
//           ),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Lottie.asset(
//                 "assets/lottie/pending.json",
//                 height: 150,
//                 width: 150,
//                 controller: animationController,
//                 onLoaded: (composition) {
//                   animationController
//                     ..duration = composition.duration
//                     ..forward();
//                 },
//               ),
//               Text(
//                 "Low Balance",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Colors.orangeAccent,
//                   fontSize: 16,
//                 ),
//               ),
//               RichText(
//                 text: TextSpan(
//                   text: "Minimum balance required for your order is\n",
//                   children: [
//                     TextSpan(
//                       text: "₹ $bal",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: AppColor.primaryColor,
//                         fontSize: 16,
//                       ),
//                     ),
//                   ],
//                   style: GoogleFonts.poppins(
//                     textStyle: TextStyle(
//                       color: Colors.black54,
//                       fontSize: 14,
//                     ),
//                   ),
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               RichText(
//                 text: TextSpan(
//                   text: "Current Balance is ",
//                   children: [
//                     TextSpan(
//                       text: "₹ ${controller.walletBalance.balance}",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: Colors.orangeAccent,
//                         fontSize: 16,
//                       ),
//                     )
//                   ],
//                   style: TextStyle(
//                     color: Colors.black54,
//                     fontSize: 14,
//                   ),
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               Row(
//                 children: [
//                   Expanded(
//                     child: FlatButton(
//                       height: 40,
//                       minWidth: 80,
//                       shape: new RoundedRectangleBorder(
//                         borderRadius: new BorderRadius.circular(
//                           10,
//                         ),
//                         side: BorderSide(
//                           width: 1,
//                           color: Colors.grey,
//                         ),
//                       ),
//                       onPressed: () {
//                         Navigator.of(context).pop();
//                       },
//                       child: Center(
//                         child: Text(
//                           "Cancel",
//                           style: TextStyle(
//                             color: Colors.black54,
//                             fontSize: 16,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     width: 16,
//                   ),
//                   Expanded(
//                     child: FlatButton(
//                       height: 40,
//                       minWidth: 80,
//                       // padding: EdgeInsets.only(top: 10),
//                       color: AppColor.primaryColor,
//                       shape: new RoundedRectangleBorder(
//                         borderRadius: new BorderRadius.circular(
//                           10,
//                         ),
//                       ),
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => AddMoneyScreen(
//                               wallet: controller.walletBalance,
//                             ),
//                           ),
//                         ).then((v) async {
//                           Navigator.of(context).pop();
//                           controller..getWallet();
//                         });
//                       },
//                       child: Center(
//                         child: Text(
//                           "Add",
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 16,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     DateFormat formatter = DateFormat('EEE d MMM yyyy');
//     return Column(
//       children: [
//         Container(
//           decoration: BoxDecoration(
//             color: AppColor.primaryColor,
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(10),
//               topRight: Radius.circular(10),
//             ),
//             boxShadow: [
//               BoxShadow(
//                 offset: Offset(0, -15),
//                 blurRadius: 20,
//                 color: Colors.grey.withOpacity(0.15),
//               )
//             ],
//           ),
//           child: SafeArea(
//             child: Padding(
//               padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text(
//                         "Delivery starts from",
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.white,
//                         ),
//                       ),
//                       Text(
//                         "${formatter.format(startFrom)}",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 14,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(
//                     child: Padding(
//                       padding: EdgeInsets.symmetric(vertical: 6),
//                       child: PressableDough(
//                         child: RoundedLoadingButton(
//                           controller: buttonController,
//                           valueColor: AppColor.primaryColor,
//                           height: 45,
//                           onPressed: () async {
//                             if (controller.allProducts.length ==
//                                 controller.frequencies.length) {
//                               if (controller.selectedAddress.id != null &&
//                                   controller.selectedAddress.bid != "0" &&
//                                   controller.selectedAddress.id!.isNotEmpty) {
//                                 await controller.getBasket(
//                                     pids: controller.pids);
//                                 if (controller
//                                     .checkBasket.product!.isNotEmpty) {
//                                   await alreadySubscribedDialog(
//                                           controller.checkBasket.product,
//                                           context)
//                                       .then((value) async {
//                                     if (value == "skip") {
//                                       await controller.onSkip(
//                                         startFrom: startFrom,
//                                         endOn: endOn!,
//                                         warnDialog: warnDialog,
//                                         subdialog: subDialog,
//                                         basketName: basketName,
//                                         minDialog: minOrderDialog,
//                                         buttonController: buttonController,
//                                         context: context,
//                                         isSkip: true,
//                                       );
//                                       buttonController.reset();
//                                     } else {
//                                       await controller.onSkip(
//                                         startFrom: startFrom,
//                                         endOn: endOn,
//                                         warnDialog: warnDialog,
//                                         subdialog: subDialog,
//                                         basketName: basketName,
//                                         minDialog: minOrderDialog,
//                                         buttonController: buttonController,
//                                         context: context,
//                                         isSkip: false,
//                                       );
//                                       buttonController.reset();
//                                     }
//                                   });
//                                 } else {
//                                   await controller.onSkip(
//                                     startFrom: startFrom,
//                                     endOn: endOn,
//                                     warnDialog: warnDialog,
//                                     subdialog: subDialog,
//                                     basketName: basketName,
//                                     minDialog: minOrderDialog,
//                                     buttonController: buttonController,
//                                     context: context,
//                                     isSkip: false,
//                                   );
//                                   buttonController.reset();
//                                 }
//                               } else {
//                                 controller.showToast(
//                                     controller.selectedAddress.bid == "0"
//                                         ? "Address is not servicable"
//                                         : "Please Select the Address");
//                                 buttonController.reset();
//                               }
//                             } else {
//                               controller.showToast(
//                                   "Product not available in your region");
//                               buttonController.reset();
//                             }
//                           },
//                           width: MediaQuery.of(context).size.width / 4,
//                           color: Colors.white,
//                           child: AutoSizeText(
//                             "CONFIRM",
//                             style: TextStyle(
//                               color: AppColor.darkText,
//                               fontSize: 14,
//                             ),
//                             maxLines: 1,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
