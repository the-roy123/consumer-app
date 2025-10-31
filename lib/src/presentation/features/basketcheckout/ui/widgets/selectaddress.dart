// import 'package:auto_size_text/auto_size_text.dart';
// import 'package:flutter/material.dart';
// import 'package:velocity_x/velocity_x.dart';

// import 'package:dailymoo/src/core/app_color.dart';
// import 'package:dailymoo/src/infrastructure/models/address_model.dart';
// import 'package:dailymoo/src/presentation/features/addresslist/ui/choose_address.dart';
// import 'package:dailymoo/src/presentation/features/basketcheckout/controller/basketcheckout.dart';
// import 'package:dailymoo/src/presentation/features/googlepick/ui/google_pick.dart';
// import 'package:lottie/lottie.dart';

// import 'headers.dart';

// class SelectAddress extends StatelessWidget {
//   final BasketCheckoutController controller;
//   final AnimationController animationController;
//   final String cutoff;
//   const SelectAddress(
//       {Key? key,
//       required this.controller,
//       required this.cutoff,
//       required this.animationController})
//       : super(key: key);

//   Future<Widget?> notAvailableDialog(BuildContext context) {
//     String name = "";
//     controller.notAvailableProducts.forEach((p) {
//       name = "${p.name}, ";
//     });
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
//                   // Configure the AnimationController with the duration of the
//                   // Lottie file and start the animation.
//                   animationController
//                     ..duration = composition.duration
//                     ..forward();
//                 },
//               ),
//               Text(
//                 "${name}not available in your address!",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: AppColor.darkText,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 14,
//                 ),
//               ),
//               20.heightBox,
//               Text(
//                 "Kindly change your address or select different product",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Colors.grey,
//                   fontSize: 14,
//                 ),
//               ),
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
//                   Navigator.of(context).pop();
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

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Headers(name: "Delivery Address"),
//         Padding(
//           padding: EdgeInsets.symmetric(
//             horizontal: 20,
//           ),
//           child: Card(
//             shadowColor: Colors.grey,
//             child: GestureDetector(
//               onTap: () async {
//                 if (controller.selectedAddress.address!.isNotEmpty) {
//                   return showModalBottomSheet<Address>(
//                     isScrollControlled: true,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.only(
//                         topLeft: Radius.circular(
//                           10,
//                         ),
//                         topRight: Radius.circular(
//                           10,
//                         ),
//                       ),
//                     ),
//                     context: context,
//                     builder: (BuildContext context) {
//                       return AddressList(
//                         addressList: controller.address.address,
//                         pid: "0",
//                       );
//                     },
//                   ).then((value) async {
//                     if (value != null) {
//                       await controller.newAddress(
//                           context, notAvailableDialog, value, cutoff);
//                     }
//                   });
//                 } else {
//                   String lat = "0.0";
//                   String lng = "0.0";
//                   if (controller.address.address!.isNotEmpty) {
//                     lat = (controller.address.address?.last == null
//                         ? "0.0"
//                         : controller.address.address?.last!.latitude)!;
//                     lng = (controller.address.address?.last == null
//                         ? "0.0"
//                         : controller.address.address?.last!.longitude)!;
//                   }
//                   Navigator.of(context)
//                       .push(
//                     MaterialPageRoute(
//                       builder: (context) => GooglePick(
//                         lat: double.parse(lat),
//                         lng: double.parse(lng),
//                       ),
//                     ),
//                   )
//                       .then((value) async {
//                     if (value != null) {
//                       await controller.newAddress(
//                           context, notAvailableDialog, value, cutoff);
//                     }
//                   });
//                 }
//               },
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       flex: 6,
//                       child: AutoSizeText.rich(
//                         TextSpan(
//                           text:
//                               "${controller.selectedAddress.label ?? "Home"}\n",
//                           children: [
//                             TextSpan(
//                               text:
//                                   "${controller.selectedAddress.deliverTo ?? ""}, ${controller.selectedAddress.deliverCno ?? ""}",
//                               style: TextStyle(
//                                 color: Colors.black87,
//                                 fontSize: 14,
//                               ),
//                             ),
//                             TextSpan(
//                               text:
//                                   "\n${(controller.selectedAddress.bid == "0") ? "(Not servicable)" : ""} ${controller.addresString}",
//                               style: TextStyle(
//                                 color: Colors.grey,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ],
//                         ),
//                         softWrap: true,
//                         overflow: TextOverflow.ellipsis,
//                         textAlign: TextAlign.left,
//                         style: TextStyle(
//                           color: (controller.selectedAddress.bid == "0")
//                               ? Colors.grey
//                               : Colors.black87,
//                           fontSize: 14,
//                         ),
//                         minFontSize: 14,
//                         maxLines: 3,
//                       ),
//                     ),
//                     Expanded(
//                       child: Icon(Icons.edit,
//                           color: AppColor.primaryColor, size: 24),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         )
//       ],
//     );
//   }
// }
