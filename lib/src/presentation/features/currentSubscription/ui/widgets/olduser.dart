import 'package:dailymoo/src/presentation/features/currentSubscription/controller/currentsubscription.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

import 'customtile.dart';
import 'headers.dart';
import 'recent_subscribe_btn.dart';

class OldUser extends StatelessWidget {
  final CurrentSubscriptionController controller;
  const OldUser({
    Key? key,
    required this.controller,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return NotificationListener<OverscrollIndicatorNotification>(
      // ignore: missing_return
      onNotification: (overscroll) {
        overscroll.disallowIndicator();
        return true;
      },
      child: ListView(
        physics: BouncingScrollPhysics(),
        children: [
          PageHeader(
            shouldPop: false,
            header: 'Subscriptions',
            subHeader: 'current',
          ),
          RecentSubSCribeSmallButton(controller: controller),
          20.heightBox,
          Headers(name: "Current Subscriptions"),
          20.heightBox,
          ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            primary: false,
            shrinkWrap: true,
            itemCount: controller.currOrders.subscription?.length ?? 0,
            itemBuilder: (BuildContext context, int index) {
              return CustomTile(
                subscription: controller.currOrders.subscription![index]!,
                controller: controller,
              );
            },
          ),
        ],
      ),
    );
  }
}
