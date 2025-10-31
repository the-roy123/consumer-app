// import 'package:flutter/material.dart';

// import 'package:dailymoo/src/core/app_color.dart';
// import 'package:dailymoo/src/presentation/features/addmoney/ui/add_money_screen.dart';
// import 'package:dailymoo/src/presentation/features/basketcheckout/controller/basketcheckout.dart';

// class Wallet extends StatelessWidget {
//   final BasketCheckoutController controller;
//   const Wallet({Key? key, required this.controller}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 20),
//       child: Card(
//         shadowColor: Colors.grey.shade300,
//         child: ListTile(
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                   builder: (context) =>
//                       AddMoneyScreen(wallet: controller.walletBalance)),
//             ).then((_) async {
//               await controller.getWallet();
//             });
//           },
//           title: Row(
//             children: [
//               Flexible(
//                 fit: FlexFit.tight,
//                 child: Text(
//                   "Wallet Balance",
//                   style: TextStyle(
//                     color: Colors.black54,
//                     fontSize: 14,
//                   ),
//                 ),
//               ),
//               // Spacer(),
//               Visibility(
//                 visible: !(MediaQuery.of(context).textScaleFactor > 1.0),
//                 child: Flexible(
//                   fit: FlexFit.tight,
//                   child: Text(
//                     "₹ ${controller.balance}",
//                     style: TextStyle(
//                       color: AppColor.darkText,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ), 
//                 ),
//               ),
//             ],
//           ),
//           subtitle: Text(
//                   "₹ ${controller.balance}",
//                   style: TextStyle(
//                     color: AppColor.darkText,
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//           leading: Icon(
//             Icons.account_balance_wallet,
//             color: AppColor.primaryColor,
//           ),
//           trailing: CircleAvatar(
//             backgroundColor: AppColor.primaryColor,
//             maxRadius: 18,
//             minRadius: 14,
//             child: Icon(
//               Icons.add,
//               color: Colors.white,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
