// import 'package:flutter/material.dart';

// import 'addchip.dart';
// import 'imagecarousel.dart';
// import 'selectpayment.dart';
// import 'titeltext.dart';
// import 'totalcard.dart';

// class WalletBody extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         NotificationListener<OverscrollIndicatorNotification>(
//           // ignore: missing_return
//           onNotification: (overscroll) {
//             overscroll.disallowGlow();
//           },
//           child: Stack(
//             children: [
//               SafeArea(
//                 child: ListView(
//                   // shrinkWrap: true,
//                   children: [
//                     TitelText(),
//                     ImageCarousel(),
//                     AddChip(),
//                     SelectPayment(),
//                     SizedBox(
//                       height: MediaQuery.of(context).size.height / 3,
//                     )
//                   ],
//                 ),
//               ),
//               Positioned(
//                 bottom: 0,
//                 left: 0,
//                 right: 0,
//                 child: TotalCard(),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
