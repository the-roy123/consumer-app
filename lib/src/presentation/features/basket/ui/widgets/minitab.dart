// import 'package:auto_size_text/auto_size_text.dart';
// import 'package:dailymoo/src/core/app_color.dart';
// import 'package:dailymoo/src/core/app_constants.dart';
// import 'package:dailymoo/src/presentation/features/auth/ui/auth_router.dart';
// import 'package:dailymoo/src/presentation/features/basketcheckout/ui/basketcheckout.dart';
// import 'package:dailymoo/src/presentation/shared/loader.dart';

// import 'package:dough/dough.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:lottie/lottie.dart';
// import 'package:velocity_x/velocity_x.dart';
// import 'package:intl/intl.dart';
// import 'package:get/get.dart';
// import 'package:provider/provider.dart';

// import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
// import 'package:dailymoo/src/presentation/features/basket/controller/basket.dart';

// import 'basket_card.dart';

// class Minitab extends StatefulWidget {
//   final Basket basket;
//   const Minitab({
//     required this.basket,
//   });

//   @override
//   _MinitabState createState() => _MinitabState();
// }

// class _MinitabState extends State<Minitab> {
//   DateFormat yearMM = DateFormat('MMM yyyy');
//   DateFormat day = DateFormat('EEEE');
//   DateFormat formatter = DateFormat('EEE d MMM yyyy');
//   DateFormat eeeeDDMM = DateFormat('EEEE dd MMM');
//   _selectDate(
//       BuildContext context, bool isStart, BacketController controller) async {
//     final ThemeData theme = Theme.of(context);

//     switch (theme.platform) {
//       case TargetPlatform.android:
//       case TargetPlatform.fuchsia:
//       case TargetPlatform.linux:
//       case TargetPlatform.windows:
//         return buildMaterialDatePicker(context, isStart, controller);
//       case TargetPlatform.iOS:
//       case TargetPlatform.macOS:
//         return buildCupertinoDatePicker(context, isStart, controller);
//     }
//   }

//   /// This builds material date picker in Android
//   buildMaterialDatePicker(
//       BuildContext context, bool isStart, BacketController controller) async {
//     var startDate = await controller.getStartdate();
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate:
//           isStart ? startDate : controller.startDate.add(Duration(days: 1)),
//       firstDate:
//           isStart ? startDate : controller.startDate.add(Duration(days: 1)),
//       lastDate: controller.maxDate,
//       fieldLabelText: 'Subcription date',
//       fieldHintText: 'Month/Date/Year',
//       errorFormatText: 'Enter valid date',
//       errorInvalidText: 'Enter date in valid range',
//       initialEntryMode: DatePickerEntryMode.calendar,
//       helpText: 'Select Date',
//       cancelText: 'Cancel',
//       confirmText: 'Okay',
//     );
//     if (picked != null && picked != controller.startDate) {
//       if (isStart) {
//         if (controller.endDate != null) {
//           if (picked.isAfter(controller.endDate!)) {
//             controller.setStartDate(picked);
//             controller.setEndDate(controller.startDate.add(Duration(days: 1)));
//           }
//         } else {
//           controller.setStartDate(picked);
//         }
//       } else {
//         if (picked.isBefore(controller.startDate)) {
//           controller
//               .setStartDate(controller.endDate!.subtract(Duration(days: 1)));
//           controller.setEndDate(picked);
//         } else {
//           controller.setEndDate(picked);
//         }
//       }
//     }
//   }

//   buildCupertinoDatePicker(
//       BuildContext context, bool isStart, BacketController controller) async {
//     var startDate = await controller.getStartdate();
//     showModalBottomSheet(
//       context: context,
//       builder: (BuildContext builder) {
//         return ListView(
//           shrinkWrap: true,
//           children: [
//             Row(
//               children: [
//                 InkWell(
//                   onTap: () {
//                     controller.setEndDate(null);
//                     Navigator.of(context).pop();
//                   },
//                   child: Padding(
//                     padding: EdgeInsets.all(20),
//                     child: Text(
//                       "Reset",
//                       style: TextStyle(fontSize: 18),
//                     ),
//                   ),
//                 ),
//                 Spacer(),
//                 InkWell(
//                   onTap: () {
//                     Navigator.of(context).pop();
//                   },
//                   child: Padding(
//                     padding: EdgeInsets.all(
//                       20,
//                     ),
//                     child: Text(
//                       "Okay",
//                       style: TextStyle(
//                         fontSize: 18,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             AspectRatio(
//               aspectRatio: 1,
//               child: CupertinoDatePicker(
//                 mode: CupertinoDatePickerMode.date,
//                 onDateTimeChanged: (picked) {
//                   if (picked != controller.startDate) {
//                     if (isStart) {
//                       if (controller.endDate != null) {
//                         if (picked.isAfter(controller.endDate!)) {
//                           controller.setStartDate(picked);
//                           controller.setEndDate(
//                               controller.startDate.add(Duration(days: 1)));
//                         }
//                       } else {
//                         controller.setStartDate(picked);
//                       }
//                     } else {
//                       if (picked.isBefore(controller.startDate)) {
//                         controller.setEndDate(picked);
//                         controller.setStartDate(
//                             controller.endDate!.subtract(Duration(days: 1)));
//                       } else {
//                         controller.setEndDate(picked);
//                       }
//                     }
//                   }
//                 },
//                 initialDateTime: isStart
//                     ? startDate
//                     : controller.startDate.add(Duration(days: 1)),
//                 maximumYear: startDate.year.toInt() + 1,
//                 minimumDate: isStart
//                     ? startDate
//                     : controller.startDate.add(Duration(days: 1)),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   Future<String?> showWarn(BuildContext context, DateFormat eeeeDDMM,
//       BacketController controller) async {
//     return showDialog<String?>(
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
//                 "assets/lottie/time.json",
//                 height: 150,
//                 width: 150,
//                 repeat: true,
//               ),
//               RichText(
//                 textAlign: TextAlign.center,
//                 text: TextSpan(
//                   children: <TextSpan>[
//                     TextSpan(
//                       text: 'Your delivery starts from\n',
//                       style: TextStyle(
//                         color: Colors.grey,
//                         fontSize: 14,
//                       ),
//                     ),
//                     TextSpan(
//                       text: '${eeeeDDMM.format(controller.startDate)}.',
//                       style: TextStyle(
//                         color: AppColor.darkText,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 14,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               20.heightBox,
//               RichText(
//                 textAlign: TextAlign.center,
//                 text: TextSpan(
//                   children: <TextSpan>[
//                     TextSpan(
//                       text: 'Subscribe before ',
//                       style: TextStyle(
//                         color: Colors.grey,
//                         fontSize: 14,
//                       ),
//                     ),
//                     TextSpan(
//                       text: '${controller.cutoffFormat}',
//                       style: TextStyle(
//                         color: AppColor.darkText,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 14,
//                       ),
//                     ),
//                     TextSpan(
//                       text: 'to get next day delivery.',
//                       style: TextStyle(
//                         color: Colors.grey,
//                         fontSize: 14,
//                       ),
//                     ),
//                   ],
//                 ),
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
//                         Navigator.of(context).pop("cancel");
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
//                   SizedBox(width: 16),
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
//                         Navigator.of(context).pop("proceed");
//                       },
//                       child: Center(
//                         child: Text(
//                           "Proceed",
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

//   checkoutRoute(
//       BuildContext context, String token, BacketController controller) {
//     if (token.isNotEmpty) {
//       context.push(
//         (context) => BasketCheckout(
//           startFrom: controller.currDate,
//           endOn: controller.endDate,
//           cutoff: controller.cuttoff,
//           basketName: controller.name,
//           at: token,
//         ),
//       );
//     } else {
//       return Get.to(() => AuthRouter(path: '/basket', args: ""));
//       //return context.pushRoute(AuthRouterRoute(path: '/basket', args: ""));
//     }
//   }

//   @override
//   void initState() {
//     Future.delayed(Duration.zero, () {
//       context.read<BacketController>().setMinitab(widget.basket);
//     });
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<BacketController>(
//       builder: (context, controller, child) {
//         return controller.appState == AppState.Busy
//             ? Loader()
//             : Stack(
//                 children: [
//                   Scrollbar(
//                     child: ListView(
//                       children: [
//                         ListView.builder(
//                           physics: NeverScrollableScrollPhysics(),
//                           primary: false,
//                           shrinkWrap: true,
//                           itemCount: widget.basket.items == null
//                               ? 0
//                               : widget.basket.items?.length,
//                           itemBuilder: (BuildContext context, int index) {
//                             return Column(
//                               children: [
//                                 controller.productRepo.isEmpty
//                                     ? Loader()
//                                     : BasketCards(
//                                         items: widget.basket.items![index],
//                                         product: controller.productRepo[index],
//                                         basketName: widget.basket.name!,
//                                         basketIndex: index,
//                                         basketMap: controller.finalBasket,
//                                         cutoff: controller.cuttoff,
//                                         controller: controller,
//                                       ),
//                                 ((controller.errorIndex == index) &&
//                                         (controller.basketCalculated ==
//                                             widget.basket.name))
//                                     ? SizedBox(
//                                         height: 30,
//                                         child: Center(
//                                           child: Text(
//                                             "The quantity should aleast be 1.",
//                                             textAlign: TextAlign.center,
//                                             style: TextStyle(
//                                               color: Colors.redAccent,
//                                               fontSize: 16,
//                                               letterSpacing: 0.5,
//                                             ),
//                                           ),
//                                         ),
//                                       )
//                                     : Center(),
//                               ],
//                             );
//                           },
//                         ),
//                         SizedBox(height: 10),
//                         Container(
//                           child: Padding(
//                             padding: EdgeInsets.symmetric(horizontal: 20),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 AutoSizeText(
//                                   "Order before ${controller.cutoffFormat} to get items delivered next day",
//                                   style: TextStyle(
//                                     color: Colors.black54,
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 16,
//                                   ),
//                                   textAlign: TextAlign.center,
//                                   maxLines: 1,
//                                 ),
//                                 Padding(
//                                   padding: EdgeInsets.symmetric(vertical: 20),
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     mainAxisSize: MainAxisSize.max,
//                                     children: [
//                                       Expanded(
//                                         child: Column(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.start,
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Text(
//                                               "Start From ",
//                                               style: TextStyle(
//                                                 color: Colors.black54,
//                                                 fontWeight: FontWeight.bold,
//                                                 fontSize: 16,
//                                               ),
//                                             ),
//                                             Padding(
//                                               padding: EdgeInsets.symmetric(
//                                                   vertical: 10),
//                                               child: GestureDetector(
//                                                 onTap: () {
//                                                   _selectDate(context, true,
//                                                       controller);
//                                                 },
//                                                 child: Container(
//                                                   width:
//                                                       context.screenWidth / 3,
//                                                   decoration: BoxDecoration(
//                                                     border: Border.all(
//                                                         color: Colors.grey),
//                                                     borderRadius:
//                                                         BorderRadius.all(
//                                                       Radius.circular(5.0),
//                                                     ),
//                                                   ),
//                                                   child: Padding(
//                                                     padding:
//                                                         EdgeInsets.symmetric(
//                                                             vertical: 10,
//                                                             horizontal: 10),
//                                                     child: Row(
//                                                       mainAxisAlignment:
//                                                           MainAxisAlignment
//                                                               .center,
//                                                       children: [
//                                                         AutoSizeText(
//                                                           "${controller.currDate.day} ",
//                                                           style: TextStyle(
//                                                             color: AppColor
//                                                                 .primaryColor,
//                                                             fontSize: 30,
//                                                           ),
//                                                           minFontSize: 24,
//                                                         ),
//                                                         AutoSizeText.rich(
//                                                           TextSpan(
//                                                             text:
//                                                                 "${yearMM.format(controller.currDate)}\n",
//                                                             children: [
//                                                               TextSpan(
//                                                                 text:
//                                                                     "${day.format(controller.currDate)}",
//                                                                 style:
//                                                                     TextStyle(
//                                                                   color: AppColor
//                                                                       .darkText,
//                                                                   fontSize: 12,
//                                                                 ),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                           softWrap: true,
//                                                           overflow: TextOverflow
//                                                               .ellipsis,
//                                                           textAlign:
//                                                               TextAlign.left,
//                                                           style: TextStyle(
//                                                             color: AppColor
//                                                                 .darkText,
//                                                             fontSize: 12,
//                                                           ),
//                                                           minFontSize: 14,
//                                                           maxLines: 3,
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                       SizedBox(width: 20),
//                                       Expanded(
//                                         child: Column(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.start,
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           mainAxisSize: MainAxisSize.min,
//                                           children: [
//                                             Text(
//                                               "End On ",
//                                               style: TextStyle(
//                                                 color: Colors.black54,
//                                                 fontWeight: FontWeight.bold,
//                                                 fontSize: 16,
//                                               ),
//                                             ),
//                                             Padding(
//                                               padding: EdgeInsets.symmetric(
//                                                 vertical: 10,
//                                               ),
//                                               child: GestureDetector(
//                                                 onTap: () {
//                                                   _selectDate(context, false,
//                                                       controller);
//                                                 },
//                                                 child: Container(
//                                                   width:
//                                                       context.screenWidth / 3,
//                                                   decoration: BoxDecoration(
//                                                     border: Border.all(
//                                                         color: Colors.grey),
//                                                     borderRadius:
//                                                         BorderRadius.all(
//                                                       Radius.circular(5.0),
//                                                     ),
//                                                   ),
//                                                   child: Padding(
//                                                     padding:
//                                                         EdgeInsets.symmetric(
//                                                       vertical: 10,
//                                                       horizontal: 10,
//                                                     ),
//                                                     child: Row(
//                                                       mainAxisAlignment:
//                                                           MainAxisAlignment
//                                                               .center,
//                                                       children: [
//                                                         AutoSizeText(
//                                                           (controller.endDate !=
//                                                                   null)
//                                                               ? "${controller.endDate!.day} "
//                                                               : "",
//                                                           style: TextStyle(
//                                                             color: AppColor
//                                                                 .primaryColor,
//                                                             fontSize: 30,
//                                                           ),
//                                                           minFontSize: 24,
//                                                         ),
//                                                         AutoSizeText.rich(
//                                                           TextSpan(
//                                                             text: (controller
//                                                                         .endDate !=
//                                                                     null)
//                                                                 ? "${yearMM.format(controller.endDate!)}\n"
//                                                                 : "Optional",
//                                                             children: [
//                                                               TextSpan(
//                                                                 text: (controller
//                                                                             .endDate !=
//                                                                         null)
//                                                                     ? "${day.format(controller.currDate)}"
//                                                                     : " ",
//                                                                 style:
//                                                                     TextStyle(
//                                                                   color: AppColor
//                                                                       .darkText,
//                                                                   fontSize: 12,
//                                                                 ),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                           softWrap: true,
//                                                           overflow: TextOverflow
//                                                               .ellipsis,
//                                                           textAlign:
//                                                               TextAlign.left,
//                                                           style: TextStyle(
//                                                             color: AppColor
//                                                                 .darkText,
//                                                             fontSize: 12,
//                                                           ),
//                                                           minFontSize: 14,
//                                                           maxLines: 3,
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                       IconButton(
//                                           icon: Icon(
//                                             Icons.delete_forever,
//                                             color: Colors.grey,
//                                           ),
//                                           onPressed: () =>
//                                               controller.setEndDate(null)),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: 100),
//                       ],
//                     ),
//                   ),
//                   Positioned(
//                     bottom: 0,
//                     left: 0,
//                     right: 0,
//                     child: Column(
//                       children: [
//                         Container(
//                           decoration: BoxDecoration(
//                             color: AppColor.primaryColor,
//                             borderRadius: BorderRadius.only(
//                               topLeft: Radius.circular(10),
//                               topRight: Radius.circular(10),
//                             ),
//                             boxShadow: [
//                               BoxShadow(
//                                 offset: Offset(0, -15),
//                                 blurRadius: 20,
//                                 color: Colors.grey.withOpacity(0.15),
//                               )
//                             ],
//                           ),
//                           child: SafeArea(
//                             child: Padding(
//                               padding: EdgeInsets.symmetric(
//                                   horizontal: 12, vertical: 6),
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Column(
//                                     mainAxisAlignment: MainAxisAlignment.start,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       Text(
//                                         "Delivery starts from",
//                                         style: TextStyle(
//                                           fontSize: 12,
//                                           color: Colors.white,
//                                         ),
//                                       ),
//                                       Text(
//                                         "${formatter.format(controller.currDate)}",
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 14,
//                                           color: Colors.white,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   Padding(
//                                     padding: EdgeInsets.symmetric(vertical: 6),
//                                     child: PressableDough(
//                                       child: FlatButton(
//                                         padding: EdgeInsets.zero,
//                                         onPressed: () async {
//                                           var result =
//                                               controller.onContinuePressed();
//                                           String _accessToken =
//                                               await controller.getToken();
//                                           if (result.isNotEmpty) {
//                                             if (result == "showwarn") {
//                                               showWarn(context, eeeeDDMM,
//                                                       controller)
//                                                   .then((value) {
//                                                 if (value == "proceed") {
//                                                   checkoutRoute(context,
//                                                       _accessToken, controller);
//                                                 }
//                                               });
//                                             } else {
//                                               checkoutRoute(context,
//                                                   _accessToken, controller);
//                                             }
//                                           }
//                                         },
//                                         color: Colors.white,
//                                         minWidth:
//                                             MediaQuery.of(context).size.width /
//                                                 4,
//                                         shape: RoundedRectangleBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(30.0)),
//                                         child: AutoSizeText(
//                                           "CONTINUE",
//                                           style: TextStyle(
//                                             color: AppColor.darkText,
//                                             fontSize: 14,
//                                           ),
//                                           maxLines: 1,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               );
//       },
//     );
//   }
// }
