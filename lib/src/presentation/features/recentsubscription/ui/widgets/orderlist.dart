import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/recentsubscription/controller/recentsub.dart';
import 'package:flutter/material.dart';

import 'package:velocity_x/velocity_x.dart';

import 'customtile.dart';
import 'noorder.dart';

class OrderList extends StatelessWidget {
  final RecentSubscriptionController controller;
  const OrderList({
    Key? key,
    required this.controller,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: controller.conusmerOrders.orders!.isEmpty
          ? NoOrder()
          : ListView(
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: controller.conusmerOrders.orders!.length,
                  itemBuilder: (context, index) => CustomTile(
                    orders: controller.conusmerOrders.orders![index]!,
                    controller: controller,
                  ),
                ),
                10.heightBox,
                VxConditional(
                  condition: controller.conusmerOrders.orders!.length >= 10,
                  builder: (context) => "Show more"
                      .text
                      .white
                      .center
                      .semiBold
                      .make()
                      .box
                      .color(AppColor.primaryColor)
                      .padding(EdgeInsets.only(
                          top: 8, bottom: 8, left: 25, right: 25))
                      .rounded
                      .make()
                      .onTap(() {
                    controller.updateCounter();
                  }),
                )
              ],
            ),
    );
  }
}
