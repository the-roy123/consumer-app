import 'package:dailymoo/src/core/styles.dart';
import 'package:dailymoo/src/presentation/features/currentSubscription/controller/currentsubscription.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:velocity_x/velocity_x.dart';

import 'loginbutton.dart';
import 'recent_subscribe_btn.dart';

class NewUser extends StatelessWidget {
  final CurrentSubscriptionController controller;
  const NewUser({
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
            subHeader: 'current',
            header: 'Subscriptions',
          ),
          RecentSubSCribeSmallButton(controller: controller),
          100.heightBox,
          Container(
            height: 200,
            width: 200,
            child: Center(
              child: Lottie.asset(
                "assets/lottie/empty_bag.json",
              ),
            ),
          ),
          Text(
            controller.accessToken.isEmpty
                ? "Login to see subscriptions"
                : "No subscriptions",
            textAlign: TextAlign.center,
            style: AppTextStyle.body,
          ),
          controller.accessToken.isEmpty
              ? SizedBox(
                  height: 20,
                )
              : SizedBox(),
          controller.accessToken.isEmpty ? LoginButton() : SizedBox(),
        ],
      ),
    );
  }
}
