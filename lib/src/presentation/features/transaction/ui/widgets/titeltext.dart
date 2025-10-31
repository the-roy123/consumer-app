import 'package:dailymoo/src/core/app_color.dart';
import 'package:flutter/material.dart';

class TitelText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: AppColor.darkText,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        Text(
          "Transactions",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColor.darkText,
            fontSize: 26,
          ),
        ),
      ],
    );
  }
}
