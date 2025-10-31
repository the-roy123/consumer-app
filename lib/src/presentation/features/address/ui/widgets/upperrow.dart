import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/styles.dart';
import 'package:flutter/material.dart';

class UpperRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 20,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: AppColor.darkText,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Address",
                style: AppTextStyle.bigHeader,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
