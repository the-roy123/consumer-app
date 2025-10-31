// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import 'package:dailymoo/src/presentation/features/basket/controller/basket.dart';
// import 'package:dailymoo/src/presentation/features/basket/ui/widgets/circletabindicator.dart';
// import 'package:dailymoo/src/presentation/shared/loader.dart';
// import 'package:dailymoo/src/presentation/shared/routeaware.dart';

// import 'widgets/minitab.dart';
// import 'widgets/pagetitel.dart';

// class BasketScreen extends StatefulWidget {
//   @override
//   _BasketScreenState createState() => _BasketScreenState();
// }

// class _BasketScreenState extends State<BasketScreen>
//     with SingleTickerProviderStateMixin, RouteAwareAnalytics {
//   String basketName = "";
//   late TabController _tabController;

//   @override
//   void initState() {
//     super.initState();
//     Future.delayed(Duration.zero, () {
//       context.read<BacketController>().getStartdate();
//       context.read<BacketController>().setInitialValues();
//       context.read<BacketController>().getDataFromHive().then((value) {
//         _tabController = new TabController(vsync: this, length: value);
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () {
//         if (context.read<BacketController>().basket.isNotEmpty) {
//           context.read<BacketController>().basket.forEach((k, v) {
//             context.read<BacketController>().removeFromBasket(k);
//           });
//         }
//         return Future.value(true);
//       },
//       child: Container(
//         height: double.infinity,
//         width: double.infinity,
//         color: Colors.white,
//         child: Consumer<BacketController>(
//           builder: (context, controller, child) {
//             return controller.basketList.isEmpty
//                 ? Loader()
//                 : DefaultTabController(
//                     length: controller.basketList.length,
//                     child: Scaffold(
//                       backgroundColor: Colors.white,
//                       appBar: AppBar(
//                         automaticallyImplyLeading: false,
//                         title: PageTitel(controller: controller),
//                         backgroundColor: Colors.white,
//                         bottom: TabBar(
//                           controller: _tabController,
//                           indicator:
//                               CircleTabIndicator(color: Colors.grey, radius: 3),
//                           tabs: List.generate(
//                             controller.basketList.length,
//                             (index) => Tab(
//                               child: Text(
//                                 '${controller.basketList[index].name}',
//                                 style: TextStyle(
//                                   color: Colors.black54,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 18,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       body: TabBarView(
//                         controller: _tabController,
//                         children: List.generate(
//                           controller.basketList.length,
//                           (index) {
//                             _tabController.addListener(() {
//                               basketName = controller
//                                   .basketList[_tabController.index].name!;
//                               controller.removeFromBasket(basketName);
//                             });
//                             return Minitab(
//                               basket: controller.basketList[index],
//                             );
//                           },
//                         ),
//                       ),
//                     ),
//                   );
//           },
//         ),
//       ),
//     );
//   }

//   @override
//   AnalyticsRoute get route => AnalyticsRoute.basket;
// }
