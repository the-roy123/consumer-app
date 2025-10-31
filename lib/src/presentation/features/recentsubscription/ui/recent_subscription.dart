import 'package:dailymoo/src/presentation/features/recentsubscription/controller/recentsub.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:dailymoo/src/presentation/shared/routeaware.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';

import 'widgets/orderlist.dart';

class RecentSubscription extends StatefulWidget {
  @override
  _RecentSubscriptionState createState() => _RecentSubscriptionState();
}

class _RecentSubscriptionState extends State<RecentSubscription>
    with RouteAwareAnalytics {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      // context.read<RecentSubscriptionController>().resetValue();
      context.read<RecentSubscriptionController>().initValue();
      context.read<RecentSubscriptionController>().getHiveProduct();
      context.read<RecentSubscriptionController>().getOrders();
    });
  }

  @override
  AnalyticsRoute get route => AnalyticsRoute.recentorder;

  @override
  Widget build(BuildContext context) {
    //ScreenUtil.init(context, width: 480, height: 1040, allowFontScaling: true);
    return Scaffold(
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_image.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Consumer<RecentSubscriptionController>(
              builder: (context, controller, child) => Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.max,
                children: [
                  PageHeader(
                    shouldPop: true,
                    subHeader: 'my',
                    header: 'Orders',
                  ),
                  20.heightBox,
                  OrderList(controller: controller),
                  10.heightBox,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
