import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/recentsubscription/ui/recent_subscription.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';

import 'package:dough/dough.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:dailymoo/src/presentation/features/currentSubscription/controller/currentsubscription.dart';

class RecentSubSCribeSmallButton extends StatelessWidget {
  final CurrentSubscriptionController controller;
  const RecentSubSCribeSmallButton({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PressableDough(
      child: GestureDetector(
        onTap: () {
          if (controller.accessToken.isNotEmpty) {
            Get.to(() => RecentSubscription());
          } else {
            Get.to(() => GlobalNavBar(index: 2));
          }
        },
        child: Container(
          width: double.infinity,
          height: 60,
          margin: EdgeInsets.zero,
          padding: EdgeInsets.symmetric(
            horizontal: 20,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColor.primaryColor,
                AppColor.testColor,
              ],
            ),
            borderRadius: new BorderRadius.circular(
              10,
            ),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Colors.grey.withOpacity(0.4),
                offset: Offset(6.0, 6.0),
                blurRadius: 6.0,
              ),
            ],
          ),
          child: Row(
            children: [
              Text(
                "Recent Orders",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
              Spacer(),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 18,
              )
            ],
          ),
        ),
      ),
    );
  }
}
