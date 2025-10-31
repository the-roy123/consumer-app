import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/home/controller/home.dart';
import 'package:dailymoo/src/presentation/features/home/ui/widgets/weeklyview.dart';
import 'package:dough/dough.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WeeklySubscriptionButton extends StatelessWidget {
  final Function() loginModal;
  final HomeController controller;

  const WeeklySubscriptionButton({
    Key? key,
    required this.loginModal,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PressableDough(
      child: GestureDetector(
        onTap: () {
          if (controller.hasAccessToken) {
            Get.to(() => WeeklyView());
          } else {
            return loginModal();
          }
        },
        child: Container(
          width: double.infinity,
          height: 60,
          margin: EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: 20,
          ),
          decoration: BoxDecoration(
            // color: AppColor.primaryColor,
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
                "Weekly Subscriptions",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
              Spacer(),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 16,
              )
            ],
          ),
        ),
      ),
    );
  }
}
