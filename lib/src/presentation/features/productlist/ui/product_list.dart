import 'package:dailymoo/src/presentation/features/productlist/controller/productlist.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/controller/globalnav.dart';
import 'package:dailymoo/src/presentation/shared/routeaware.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import 'widgets/body.dart';

class ProductsList extends StatefulWidget {
  final int index;
  final String catName;

  const ProductsList({Key? key, required this.index, required this.catName})
      : super(key: key);

  @override
  _ProductsListState createState() => _ProductsListState();
}

class _ProductsListState extends State<ProductsList>
    with SingleTickerProviderStateMixin, RouteAwareAnalytics {
  GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  final ItemScrollController tabScrollController = ItemScrollController();

  late TabController tabController;

  final ItemScrollController itemScrollController = ItemScrollController();
  final ItemPositionsListener itemPositionsListener =
      ItemPositionsListener.create();
  ScrollController controller = ScrollController();

  int selectedIndex = 0;
  String catName = "";

  @override
  void initState() {
    super.initState();
    catName = widget.catName;
    selectedIndex = widget.index;
    Future.delayed(
      Duration.zero,
      () {
        context.read<ProductListController>().initValue();
        context.read<ProductListController>().getHiveProducts(
              index: widget.index,
              catName: widget.catName,
            );
      },
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  // Future<bool> onWillPop() async {
  //   context.read<GlobalNavController>().onTabSelected(0);
  //   return true;
  // }
  Future<bool> onWillPop() async {
    final canPop = Navigator.of(context).canPop();

    if (canPop) {
      // Opened via Get.to() → allow back
      return true;
    } else {
      context.read<GlobalNavController>().onTabSelected(0);
      return false;
    }
  }

  @override
  AnalyticsRoute get route => AnalyticsRoute.productlist;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onWillPop,
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Consumer<ProductListController>(
            builder: (context, controller, child) => Body(
              controller: controller,
              tabScrollController: tabScrollController,
              scaffoldKey: _scaffoldKey,
            ),
          ),
        ),
      ),
    );
  }
}
