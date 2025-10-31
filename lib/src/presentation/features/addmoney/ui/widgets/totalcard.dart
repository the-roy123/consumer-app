// import 'package:dailymoo/src/core/app_color.dart';
// import 'package:dailymoo/src/infrastructure/models/coupons.dart';
// import 'package:dailymoo/src/infrastructure/models/profile/wallet_balance.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:fluttertoast/fluttertoast.dart';

// class TotalCard extends StatelessWidget {
//   const TotalCard({
//     Key? key,
//     required this.textFieldController,
//     required this.couponController,
//     required this.onCouponChanged,
//     required this.wallet,
//   }) : super(key: key);

//   final TextEditingController textFieldController;
//   final TextEditingController couponController;
//   final Function(String) onCouponChanged;
//   final WalletBalance wallet;

//   @override
//   Widget build(BuildContext context) {
//     return DecoratedBox(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(10),
//           topRight: Radius.circular(10),
//         ),
//         boxShadow: [
//           BoxShadow(
//             offset: Offset(0, -15),
//             blurRadius: 20,
//             color: Colors.grey.withOpacity(0.15),
//           )
//         ],
//       ),
//       child: Padding(
//         padding: EdgeInsets.symmetric(
//           horizontal: 12,
//           vertical: 6,
//         ),
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 Flexible(
//                   child: Text(
//                     "₹ ",
//                     style: TextStyle(
//                       color: AppColor.primaryColor,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 18,
//                     ),
//                   ),
//                 ),
//                 Flexible(
//                   flex: 4,
//                   child: TextField(
//                     controller: textFieldController,
//                     cursorColor: AppColor.primaryColor,
//                     textInputAction: TextInputAction.done,
//                     style: TextStyle(
//                       color: AppColor.primaryColor,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 18,
//                     ),
//                     decoration: InputDecoration(
//                       hintText: "Enter Amount",
//                       hintStyle: TextStyle(
//                           color: Colors.grey.shade400,
//                           // fontWeight: FontWeight.bold,
//                           fontSize: 14),
//                       border: InputBorder.none,
//                       disabledBorder: UnderlineInputBorder(
//                         borderSide: new BorderSide(
//                           color: Colors.grey,
//                           width: 1.0,
//                         ),
//                       ),
//                       enabledBorder: UnderlineInputBorder(
//                         borderSide: new BorderSide(
//                           color: AppColor.secondaryColor,
//                           width: 1.0,
//                         ),
//                       ),
//                       contentPadding: EdgeInsets.symmetric(horizontal: 10),
//                       // enabled: (textFieldController.text.isNotEmpty),
//                     ),
//                     // autofocus: true,
//                     keyboardType: TextInputType.numberWithOptions(signed: true),
//                     inputFormatters: <TextInputFormatter>[
//                       FilteringTextInputFormatter.digitsOnly
//                     ],

//                     onChanged: onCouponChanged,
//                   ),
//                 ),
//                 Spacer(),
//                 Visibility(
//                   visible: wallet.activateCoupon == "1",
//                   child: Flexible(
//                     flex: 2,
//                     child: GestureDetector(
//                       onTap: () {
//                         // if (!coupApplied) {
//                         if (textFieldController.text.isNotEmpty) {
//                           return showCouponSheet(textFieldController.text)
//                               .then((c) {
//                             coup = c as Coupons;
//                             couponValidity = coup.status ?? "invalid";
//                             if (couponValidity == "valid") {
//                               setState(() {
//                                 couponMessage = coup.msg!;
//                                 appliedCoupon = coup.coupon!;
//                               });
//                             } else {
//                               setState(() {
//                                 coup = Coupons();
//                               });
//                             }
//                           });
//                         } else {
//                           Fluttertoast.showToast(msg: "Enter amount");
//                         }
//                         // }
//                       },
//                       child: Align(
//                         alignment: Alignment.centerRight,
//                         child: Text(
//                           "Apply coupon",
//                           // textAlign: TextAlign.right,
//                           style: TextStyle(
//                             color: Colors.black54,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             Container(
//               color: AppColor.primaryColor,
//               height: 1,
//               width: double.infinity,
//             ),
//             SizedBox(height: 16),
//             (couponValidity == "valid")
//                 ? (isLower)
//                     ? Text(
//                         "${coup.minMsg}",
//                         // textAlign: TextAlign.right,
//                         style: TextStyle(color: Colors.redAccent, fontSize: 12),
//                       )
//                     : Text(
//                         "$couponMessage",
//                         // textAlign: TextAlign.right,
//                         style: TextStyle(
//                           color: AppColor.primaryColor,
//                           fontSize: 12,
//                         ),
//                       )
//                 : Center(),
//             (couponValidity == "valid") ? SizedBox(height: 16) : Center(),
//             _addMoneyButton(context),
//             SizedBox(height: 10),
//             // Platform.isIOS
//             //     ? SizedBox(
//             //         height: 30,
//             //       )
//             //     : Center(),
//           ],
//         ),
//       ),
//     );
//   }
// }
