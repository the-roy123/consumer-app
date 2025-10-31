// import 'package:auto_size_text/auto_size_text.dart';
// import 'package:dailymoo/src/presentation/features/basketcheckout/controller/basketcheckout.dart';
// import 'package:flutter/material.dart';

// class RowProduct extends StatelessWidget {
//   final String keyVal;
//   final String frequency;
//   final BasketCheckoutController controller;
//   const RowProduct(
//       {required this.keyVal,
//       required this.frequency,
//       required this.controller});
//   getFreq() async {
//     return await controller.getFreq(frequency);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           flex: 1,
//           child: Padding(
//             padding: EdgeInsets.only(left: 20),
//             child: AutoSizeText(
//               keyVal,
//               style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 14,
//                 fontWeight: FontWeight.w500,
//               ),
//               maxLines: 1,
//             ),
//           ),
//         ),
//         Expanded(
//           flex: 2,
//           child: AutoSizeText(
//             "$getFreq",
//             softWrap: true,
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.black54,
//               fontSize: 14,
//             ),
//             maxLines: 1,
//           ),
//         ),
//       ],
//     );
//   }
// }
