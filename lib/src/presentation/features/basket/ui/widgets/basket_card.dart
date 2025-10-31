// import 'package:auto_size_text/auto_size_text.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:dailymoo/src/presentation/features/basket/controller/basket.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:dailymoo/src/core/app_color.dart';
// import 'package:dailymoo/src/core/humanize.dart' as humanize;
// import 'package:dailymoo/src/core/services/api_service.dart';
// import 'package:dailymoo/src/infrastructure/models/basket_map.dart';
// import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
// import 'package:dailymoo/src/presentation/shared/expanded_section.dart';

// class BasketCards extends StatefulWidget {
//   final Item items;
//   final Product product;
//   final String basketName;
//   final int basketIndex;
//   final BasketMap basketMap;
//   final String cutoff;
//   final BacketController controller;

//   const BasketCards({
//     Key? key,
//     required this.items,
//     required this.product,
//     required this.basketName,
//     required this.basketIndex,
//     required this.basketMap,
//     required this.cutoff,
//     required this.controller,
//   }) : super(key: key);
//   @override
//   _BasketCardsState createState() => _BasketCardsState();
// }

// class _BasketCardsState extends State<BasketCards>
//     with SingleTickerProviderStateMixin {
//   final frontKey = GlobalKey();
//   final backKey = GlobalKey();
//   late AnimationController animation;
//   late Animation<double> _fadeInFadeOut;
//   bool isEditting = false;
//   List<String> weekDays = ["S", "M", "T", "W", "T", "F", "S"];
//   late Map<String, String> _getPrefilledFreq;
//   late Map<String, String> _fillFreq;
//   int quantity = 0;
//   List<String> _frequency = [
//     "Everyday",
//     "Someday",
//     "Alternate Days",
//     "On Interval"
//   ];
//   String selectedFreq = "Everyday";
//   List<int> resetWeekQuantity = [0, 0, 0, 0, 0, 0, 0];
//   List<int> weekQuantity = [0, 0, 0, 0, 0, 0, 0];
//   List<bool> isWeekDaySelected = [
//     false,
//     false,
//     false,
//     false,
//     false,
//     false,
//     false
//   ];
//   List<Map<String, String>> finalMap = [];
//   late int _finalQ;
//   int index = -1;
//   bool showQuantityError = false;
//   final formKey = GlobalKey<FormState>();
//   String intervalDay = "3rd";
//   late BasketMap map;
//   String intervalFreq = "";

//   @override
//   void initState() {
//     super.initState();
//     animation = AnimationController(
//       vsync: this,
//       duration: Duration(seconds: 1),
//     );
//     _fadeInFadeOut = Tween<double>(begin: 0.0, end: 1.0).animate(animation);
//     animation.forward();
//     _finalQ = 1;
//     // _currentCount = widget.items.qty;
//     quantity = widget.items.qty!;
//     _finalQ = quantity;
//     _getPrefilledFreq = {
//       "Everyday": "Everyday",
//       "Customize": "Someday",
//       "On-Interval(Every 2nd day)": "Alternate Days",
//     };
//     _fillFreq = {
//       "Everyday": "Everyday",
//       "Someday": "Customize",
//       "Alternate Days": "On-Interval(Every 2nd day)",
//     };
//     if (widget.items.frequency!.contains("On-Interval") &&
//         !widget.items.frequency!.contains("2nd")) {
//       selectedFreq = "On Interval";
//       intervalFreq = widget.items.frequency!.split("(")[1].split(")").first;
//       intervalDay =
//           widget.items.frequency!.replaceAll(new RegExp(r'[^0-9]'), '');
//       intervalDay = humanize.ordinal(int.parse(intervalDay));
//       //intervalDay = widget.items.frequency.substring(18, 21);
//     } else {
//       selectedFreq = _getPrefilledFreq[widget.items.frequency]!;
//     }
//     // selectedFreq = _getPrefilledFreq[widget.items.frequency];
//     if (selectedFreq == "Someday") {
//       weekQuantity = [
//         int.parse(widget.items.sun!),
//         int.parse(widget.items.mon!),
//         int.parse(widget.items.tue!),
//         int.parse(widget.items.wed!),
//         int.parse(widget.items.thu!),
//         int.parse(widget.items.fri!),
//         int.parse(widget.items.sat!)
//       ];
//       // sorted = weekQuantity;
//       // sorted.sort();
//       // maxAmount = weekQuantity.reduce(max);
//       // print(maxAmount);
//       finalMap = [
//         {"sun": widget.items.sun!},
//         {"mon": widget.items.mon!},
//         {"tue": widget.items.tue!},
//         {"wed": widget.items.wed!},
//         {"thu": widget.items.thu!},
//         {"fri": widget.items.fri!},
//         {"sat": widget.items.sat!}
//       ];
//       //print(finalMap);
//       isWeekDaySelected = [
//         (weekQuantity[0] > 0) ? true : false,
//         (weekQuantity[1] > 0) ? true : false,
//         (weekQuantity[2] > 0) ? true : false,
//         (weekQuantity[3] > 0) ? true : false,
//         (weekQuantity[4] > 0) ? true : false,
//         (weekQuantity[5] > 0) ? true : false,
//         (weekQuantity[6] > 0) ? true : false
//       ];
//     }
//     // var startDate = DateTime.now();
//     // DateFormat format = DateFormat("HH:mm");
//     // DateTime one = format.parse(format.format(startDate));
//     // DateTime two = format.parse(widget.cutoff);
//     // if (two.difference(one).isNegative) {
//     //   startDate = startDate.add(Duration(days: 2));
//     // } else {
//     //   startDate = startDate.add(Duration(days: 1));
//     // }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (widget.controller.basket.isNotEmpty) {
//       map = widget.controller.basket[widget.basketName]!;
//     } else {
//       map = widget.basketMap;
//     }
//     if (map.name!.isEmpty) {
//       map = widget.basketMap;
//     }
//     return Card(
//       elevation: 6,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(
//           10,
//         ),
//         side: BorderSide(
//           color: Colors.grey.shade300,
//           width: 1,
//         ),
//       ),
//       shadowColor: Colors.black38,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _freq(),
//           Container(
//             color: Colors.grey.shade300,
//             height: 1,
//             width: double.infinity,
//           ),
//           Padding(
//             padding: EdgeInsets.only(
//               left: 10,
//               right: 10,
//               bottom: 10,
//               top: 4,
//             ),
//             child: Column(
//               children: [
//                 _front(widget.controller),
//                 ExpandedSection(
//                     child: _back(widget.controller), expand: isEditting),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _back(BacketController controller) {
//     return Column(
//       key: backKey,
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Row(
//               children: [
//                 Expanded(
//                   child: Text(
//                     "Frequency :",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       color: Colors.black54,
//                       fontSize: 14,
//                       fontWeight: FontWeight.bold,
//                     ),
//                     maxLines: 1,
//                   ),
//                 ),
//                 Expanded(
//                   child: Center(
//                     child: DropdownButtonHideUnderline(
//                       child: DropdownButton<String>(
//                         elevation: 4,
//                         value: selectedFreq,
//                         items: _frequency.map((String value) {
//                           return DropdownMenuItem<String>(
//                             value: value,
//                             child: Text(
//                               value,
//                               style: TextStyle(
//                                 color: Colors.black54,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           );
//                         }).toList(),
//                         onChanged: (val) {
//                           selectedFreq = val!;
//                           if (val == "On Interval") {
//                             intervalFreq = "Every 3rd day";
//                             String f = "On-Interval(Every 3rd day)";
//                             map.frequency![widget.basketIndex] = f;
//                           } else {
//                             map.frequency![widget.basketIndex] =
//                                 _fillFreq[selectedFreq];
//                           }

//                           controller.addToBasket(widget.basketName, map);
//                         },
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             (selectedFreq == "Someday") ? _weeklist(controller) : Center(),
//             // _addsub(),
//             (selectedFreq != "Someday" && selectedFreq != "On Interval")
//                 ? _quantityPicker(context, controller)
//                 : Center(),
//             (selectedFreq == "On Interval")
//                 ? Row(
//                     children: [
//                       Expanded(child: _onInterval(controller)),
//                       Expanded(child: _quantityPicker(context, controller)),
//                     ],
//                   )
//                 : Center(),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _front(BacketController controller) {
//     return Column(
//       key: frontKey,
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Expanded(
//               flex: 1,
//               child: CachedNetworkImage(
//                 imageUrl: "${ApiService.ASSETS_API}${widget.product.icon}",
//                 placeholder: (context, url) => Image.asset(
//                   "assets/icons/placeholder.png",
//                   height: 100,
//                   width: 100,
//                 ),
//                 imageBuilder: (context, imageProvider) => Container(
//                   height: 100,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     image: DecorationImage(
//                       image: imageProvider,
//                     ),
//                   ),
//                 ),
//                 errorWidget: (context, url, error) => Icon(Icons.error),
//               ),
//             ),
//             Expanded(
//               flex: 3,
//               child: Padding(
//                 padding: EdgeInsets.only(right: 10),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(
//                       flex: 6,
//                       child: Padding(
//                         padding: EdgeInsets.only(
//                           left: 10,
//                         ),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               "${widget.product.name}",
//                               style: TextStyle(
//                                 color: Colors.black54,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               maxLines: 1,
//                             ),
//                             Text(
//                               "${widget.product.package}",
//                               style: TextStyle(
//                                 color: Colors.grey,
//                                 fontSize: 14,
//                               ),
//                             ),
//                             Text(
//                               "₹ ${widget.product.price}",
//                               style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.black54,
//                                 fontSize: 16,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     Expanded(
//                       flex: 1,
//                       child: MaterialButton(
//                         onPressed: () {
//                           setState(() {
//                             isEditting = !isEditting;
//                           });
//                         },
//                         padding: EdgeInsets.zero,
//                         color: AppColor.primaryColor,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: Align(
//                           alignment: Alignment.center,
//                           child: Icon(
//                             (isEditting) ? Icons.arrow_upward : Icons.edit,
//                             color: Colors.white,
//                             size: 14,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             )
//           ],
//         ),
//         ((selectedFreq == "Someday") && isEditting == false)
//             ? FadeTransition(
//                 opacity: _fadeInFadeOut,
//                 child: _editweek(controller),
//               )
//             : Center(),
//       ],
//     );
//   }

//   Widget _freq() {
//     return Padding(
//       padding: EdgeInsets.symmetric(
//         vertical: 4,
//         horizontal: 10,
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Text(
//               (selectedFreq != "On Interval")
//                   ? "$selectedFreq"
//                   : "$intervalFreq",
//               textAlign: TextAlign.left,
//               softWrap: true,
//               style: GoogleFonts.poppins(
//                 textStyle: TextStyle(
//                   fontWeight: FontWeight.w500,
//                   // color: Colors.black54,
//                   color: Colors.black54,
//                   fontSize: 14,
//                 ),
//               ),
//             ),
//           ),
//           !(selectedFreq == "Someday")
//               ? Expanded(
//                   child: Row(
//                     children: [
//                       AutoSizeText(
//                         "Quantity",
//                         style: TextStyle(
//                           color: Colors.grey,
//                           fontSize: 14,
//                           fontWeight: FontWeight.w500,
//                         ),
//                         maxLines: 1,
//                       ),
//                       SizedBox(
//                         width: 10,
//                       ),
//                       AutoSizeText(
//                         "$_finalQ",
//                         softWrap: true,
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black54,
//                           fontSize: 14,
//                         ),
//                         maxLines: 1,
//                       ),
//                     ],
//                   ),
//                 )
//               : Center(),
//         ],
//       ),
//     );
//   }

//   Widget _editweek(BacketController controller) {
//     return ListView(
//       shrinkWrap: true,
//       physics: NeverScrollableScrollPhysics(),
//       children: [
//         GridView.count(
//           crossAxisCount: weekDays.length,
//           shrinkWrap: true,
//           physics: NeverScrollableScrollPhysics(),
//           children: List.generate(
//             weekDays.length,
//             (index) => Padding(
//               padding: EdgeInsets.symmetric(
//                 horizontal: 10,
//                 vertical: 10,
//               ),
//               child: Material(
//                 // onPressed: () {
//                 //   setState(() {
//                 //     isWeekDaySelected[index] = !isWeekDaySelected[index];
//                 //   });
//                 // },
//                 color: isWeekDaySelected[index]
//                     ? AppColor.primaryColor
//                     : Colors.white,
//                 child: Center(
//                   child: Text(
//                     weekDays[index],
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       color: isWeekDaySelected[index]
//                           ? Colors.white
//                           : AppColor.primaryColor,
//                       fontSize: 20,
//                     ),
//                   ),
//                 ),
//                 elevation: 4,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//           ),
//         ),
//         GridView.count(
//           shrinkWrap: true,
//           crossAxisCount: weekQuantity.length,
//           physics: NeverScrollableScrollPhysics(),
//           children: List.generate(
//             weekDays.length,
//             (index) => Padding(
//               padding: EdgeInsets.symmetric(
//                 horizontal: 10,
//                 vertical: 10,
//               ),
//               child: Center(
//                 child: Text(
//                   (isWeekDaySelected[index])
//                       ? weekQuantity[index].toString()
//                       : "0",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black54,
//                     fontSize: 18,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _weeklist(BacketController controller) {
//     return Padding(
//       padding: EdgeInsets.symmetric(
//         horizontal: 10,
//         //vertical: 10,
//       ),
//       child: Column(
//         children: [
//           ListView(
//             shrinkWrap: true,
//             physics: NeverScrollableScrollPhysics(),
//             children: [
//               GridView.count(
//                 crossAxisCount: weekDays.length,
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 children: List.generate(
//                   weekDays.length,
//                   (index) => Padding(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: 10,
//                       vertical: 10,
//                     ),
//                     child: MaterialButton(
//                       onPressed: () {
//                         setState(() {
//                           isWeekDaySelected[index] = !isWeekDaySelected[index];
//                           if (isWeekDaySelected[index]) {
//                             weekQuantity[index] = 1;
//                             _finalQ = 1;
//                           }
//                           if (!isWeekDaySelected[index]) {
//                             weekQuantity[index] = 0;
//                             index = -1;
//                           }
//                           this.index = index;
//                           finalMap = [
//                             {"sun": "${weekQuantity[0]}"},
//                             {"mon": "${weekQuantity[1]}"},
//                             {"tue": "${weekQuantity[2]}"},
//                             {"wed": "${weekQuantity[3]}"},
//                             {"thu": "${weekQuantity[4]}"},
//                             {"fri": "${weekQuantity[5]}"},
//                             {"sat": "${weekQuantity[6]}"}
//                           ];
//                           map.finalMap![widget.basketIndex] = finalMap;
//                           controller.addToBasket(widget.basketName, map);
//                         });
//                       },
//                       elevation: 4,
//                       color: (weekQuantity[index] < 1)
//                           ? Colors.white
//                           : (isWeekDaySelected[index] && this.index == index)
//                               ? AppColor.primaryColor
//                               : AppColor.secondaryColor,
//                       child: Center(
//                         child: Text(
//                           weekDays[index],
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             color: isWeekDaySelected[index]
//                                 ? Colors.white
//                                 : AppColor.primaryColor,
//                             fontSize: 18,
//                           ),
//                         ),
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               GridView.count(
//                 shrinkWrap: true,
//                 crossAxisCount: weekQuantity.length,
//                 physics: NeverScrollableScrollPhysics(),
//                 children: List.generate(
//                   weekDays.length,
//                   (index) => Padding(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: 10,
//                       vertical: 10,
//                     ),
//                     child: Center(
//                       child: Text(
//                         (isWeekDaySelected[index])
//                             ? weekQuantity[index].toString()
//                             : "0",
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black54,
//                           fontSize: 18,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           _quantityPicker(context, controller),
//         ],
//       ),
//     );
//   }

//   Widget _onInterval(BacketController controller) {
//     // selectedFreq = "On-Interval(Every 3rd day)";
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Text(
//           "Every",
//           style: TextStyle(
//             color: Colors.black54,
//             fontSize: 16,
//           ),
//         ),
//         SizedBox(
//           width: 10,
//         ),
//         SizedBox(
//           height: 60,
//           // width: 100,
//           child: Center(
//             child: DropdownButtonHideUnderline(
//               child: DropdownButton<String>(
//                 elevation: 4,
//                 value: intervalDay,
//                 // hint: Text(
//                 //   "nth",
//                 //   style: TextStyle(
//                 //     fontWeight: FontWeight.bold,
//                 //     fontSize: 16,
//                 //   ),
//                 // ),
//                 items: <String>['2nd', '3rd', '4th', '5th', '6th', '7th']
//                     .map((String value) {
//                   return DropdownMenuItem<String>(
//                     value: value,
//                     child: Text(
//                       value,
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black54,
//                         fontSize: 16,
//                       ),
//                     ),
//                   );
//                 }).toList(),
//                 onChanged: (val) {
//                   setState(() {
//                     intervalDay = humanize.ordinal(int.parse(val![0]));
//                     String f = "On-Interval(Every $intervalDay day)";
//                     intervalFreq = "Every $intervalDay day";
//                     // selectedFreq = f;
//                     map.frequency![widget.basketIndex] = f;
//                   });
//                   controller.addToBasket(widget.basketName, map);
//                   print(controller.basket[widget.basketName]!
//                       .frequency![widget.basketIndex]);
//                 },
//               ),
//             ),
//           ),
//         ),
//         SizedBox(
//           width: 10,
//         ),
//         Text(
//           "day",
//           style: TextStyle(
//             color: Colors.black54,
//             fontSize: 16,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _quantityPicker(BuildContext context, BacketController controller) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Flexible(
//           child: _addsubButton(
//             icon: Icons.remove,
//             onPressed: () {
//               setState(
//                 () {
//                   if (_finalQ >= 1) {
//                     _finalQ--;
//                     if (selectedFreq == "Someday") {
//                       weekQuantity[index] = _finalQ;
//                       if (weekQuantity[index] < 1) {
//                         isWeekDaySelected[index] = false;
//                       }
//                       finalMap = [
//                         {"sun": "${weekQuantity[0]}"},
//                         {"mon": "${weekQuantity[1]}"},
//                         {"tue": "${weekQuantity[2]}"},
//                         {"wed": "${weekQuantity[3]}"},
//                         {"thu": "${weekQuantity[4]}"},
//                         {"fri": "${weekQuantity[5]}"},
//                         {"sat": "${weekQuantity[6]}"}
//                       ];
//                       map.finalMap![widget.basketIndex] = finalMap;
//                     } else {
//                       map.quantity![widget.basketIndex] = "$_finalQ";
//                     }
//                   } else {
//                     _finalQ = 0;
//                   }
//                   controller.addToBasket(widget.basketName, map);
//                 },
//               );
//             },
//           ),
//         ),
//         Flexible(
//           child: SizedBox(
//             height: 30,
//             width: 30,
//             child: Center(
//               child: Text(
//                 "${_finalQ.toInt()}",
//                 style: TextStyle(
//                   color: AppColor.darkText,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 18,
//                 ),
//               ),
//             ),
//           ),
//         ),
//         Flexible(
//           child: _addsubButton(
//             icon: Icons.add,
//             onPressed: () {
//               setState(() {
//                 _finalQ++;
//                 if (selectedFreq == "Someday") {
//                   weekQuantity[index] = _finalQ;
//                   finalMap = [
//                     {"sun": "${weekQuantity[0]}"},
//                     {"mon": "${weekQuantity[1]}"},
//                     {"tue": "${weekQuantity[2]}"},
//                     {"wed": "${weekQuantity[3]}"},
//                     {"thu": "${weekQuantity[4]}"},
//                     {"fri": "${weekQuantity[5]}"},
//                     {"sat": "${weekQuantity[6]}"}
//                   ];
//                   map.finalMap![widget.basketIndex] = finalMap;
//                 } else {
//                   map.quantity![widget.basketIndex] = "$_finalQ";
//                 }

//                 controller.addToBasket(widget.basketName, map);
//                 if (checkZeroQuantity()) {
//                   showQuantityError = !checkZeroQuantity();
//                 }
//               });
//             },
//           ),
//         )
//       ],
//     );
//   }

//   Widget _addsubButton({IconData? icon, void Function()? onPressed, Key? key}) {
//     return MaterialButton(
//       key: key,
//       color: AppColor.primaryColor,
//       onPressed: onPressed,
//       elevation: 5,
//       child: Icon(
//         icon,
//         size: 24,
//         color: Colors.white,
//       ),
//       padding: EdgeInsets.all(6),
//       shape: CircleBorder(),
//     );
//   }

//   bool checkZeroQuantity() {
//     if (arrayContainsOtherThanZero(weekQuantity) && selectedFreq == "Someday") {
//       return true;
//     } else if (_finalQ > 0 && selectedFreq == "Someday") {
//       return true;
//     }
//     return false;
//   }

//   bool arrayContainsOtherThanZero(List<int> list) {
//     for (int i = 0; i < list.length; i++) {
//       if (list[i] != 0) {
//         return true;
//       }
//     }
//     return false;
//   }
// }
