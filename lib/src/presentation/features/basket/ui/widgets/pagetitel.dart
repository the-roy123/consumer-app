// import 'package:dailymoo/src/core/app_color.dart';
// import 'package:dailymoo/src/presentation/features/basket/controller/basket.dart';
// import 'package:flutter/material.dart';

// class PageTitel extends StatelessWidget {
//   final BacketController controller;
//   const PageTitel({Key? key, required this.controller}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 20),
//       child: Row(
//         children: [
//           IconButton(
//             icon: Icon(
//               Icons.arrow_back_ios,
//               color: AppColor.darkText,
//             ),
//             onPressed: () {
//               if (controller.basket.isEmpty) {
//                 if (controller.basket.isNotEmpty) {
//                   controller.basket.forEach((k, v) {
//                     controller.removeFromBasket(k);
//                   });
//                 }
//               }
//               return Navigator.pop(context);
//             },
//           ),
//           Text(
//             "Baskets",
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: AppColor.darkText,
//               fontSize: 22,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
