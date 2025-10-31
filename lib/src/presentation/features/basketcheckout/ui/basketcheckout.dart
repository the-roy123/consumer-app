// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';
// import 'package:velocity_x/velocity_x.dart';

// import 'package:dailymoo/src/core/app_constants.dart';
// import 'package:dailymoo/src/presentation/features/basketcheckout/controller/basketcheckout.dart';
// import 'package:dailymoo/src/presentation/shared/loader.dart';
// 

// import 'widgets/headers.dart';
// import 'widgets/producttitel.dart';
// import 'widgets/selectaddress.dart';
// import 'widgets/subsummary.dart';
// import 'widgets/titel.dart';
// import 'widgets/totalcard.dart';
// import 'widgets/wallet.dart';

// class BasketCheckout extends StatefulWidget {
//   final DateTime startFrom;
//   final DateTime? endOn;
//   final String cutoff;
//   final String basketName;
//   final String at;

//   const BasketCheckout({
//     Key? key,
//     required this.startFrom,
//     this.endOn,
//     required this.cutoff,
//     required this.basketName,
//     required this.at,
//   }) : super(key: key);

//   @override
//   _BasketCheckoutState createState() => _BasketCheckoutState();
// }

// class _BasketCheckoutState extends State<BasketCheckout>
//     with TickerProviderStateMixin {
//   late AnimationController _controller;

//   RoundedLoadingButtonController _buttonController =
//       new RoundedLoadingButtonController();

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(vsync: this);
//     Future.delayed(Duration.zero, () {
//       context.read<BasketCheckoutController>().initValue();
//       context
//           .read<BasketCheckoutController>()
//           .getUserAddress(basketName: widget.basketName, cutoff: widget.cutoff);
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         child: Container(
//           height: double.infinity,
//           decoration: BoxDecoration(
//             image: DecorationImage(
//               image: AssetImage("assets/background_image.png"),
//               fit: BoxFit.fill,
//             ),
//           ),
//           child: SafeArea(
//             bottom: false,
//             child: Stack(
//               children: [
//                 Consumer<BasketCheckoutController>(
//                   builder: (context, controller, child) => controller
//                               .appState ==
//                           AppState.Busy
//                       ? Loader()
//                       : Stack(
//                           children: [
//                             ListView(
//                               physics: BouncingScrollPhysics(),
//                               children: [
//                                 Titel(),
//                                 10.heightBox,
//                                 SelectAddress(
//                                   controller: controller,
//                                   animationController: _controller,
//                                   cutoff: widget.cutoff,
//                                 ),
//                                 10.heightBox,
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Headers(name: "Subscription Detail"),
//                                     ListView.builder(
//                                       physics: NeverScrollableScrollPhysics(),
//                                       primary: false,
//                                       shrinkWrap: true,
//                                       itemCount: controller.allProducts.length,
//                                       itemBuilder:
//                                           (BuildContext context, int index) {
//                                         List<String> ids = [];
//                                         controller.allProducts.forEach((p) {
//                                           ids.add(p.id!);
//                                         });
//                                         int ind = ids
//                                             .indexOf(controller.pids[index]!);
//                                         return ProductTitel(
//                                           product: controller.allProducts[ind],
//                                           frequency:
//                                               controller.frequencies[index]!,
//                                           weakQuantity:
//                                               controller.weekQuantity[index],
//                                           allQuantity:
//                                               controller.allQty[index]!,
//                                           controller: controller,
//                                         );
//                                       },
//                                     ),
//                                   ],
//                                 ),
//                                 10.heightBox,
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Headers(name: "Subscription Summary"),
//                                     SubSummary(
//                                       startFrom: widget.startFrom,
//                                       endOn: widget.endOn,
//                                     ),
//                                   ],
//                                 ),
//                                 10.heightBox,
//                                 Wallet(controller: controller),
//                                 120.heightBox,
//                               ],
//                             ),
//                             Positioned(
//                               bottom: 0,
//                               left: 0,
//                               right: 0,
//                               child: TotalCard(
//                                 animationController: _controller,
//                                 startFrom: widget.startFrom,
//                                 endOn: widget.endOn,
//                                 controller: controller,
//                                 buttonController: _buttonController,
//                                 basketName: widget.basketName,
//                               ),
//                             ),
//                           ],
//                         ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
