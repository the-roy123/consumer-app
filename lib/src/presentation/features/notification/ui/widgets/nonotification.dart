import 'package:dailymoo/src/core/app_color.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'pagetitel.dart';

class NoNotification extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        PageTitel(),
        Container(
          // height: double.infinity,
          width: double.infinity,
          child: Center(
            child: Lottie.asset(
              "assets/lottie/empty_bag.json",
            ),
          ),
        ),
        Text(
          "No notifications",
          style: TextStyle(
            color: AppColor.darkText,
            fontSize: 18,
          ),
        ),
        SizedBox(
          height: 200,
        ),
      ],
    );
  }
}
