import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/styles.dart';
import 'package:flutter/material.dart';

class TitelText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(top: 20),
        child: Row(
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
                  "my",
                  style: AppTextStyle.smallHeader,
                ),
                Text(
                  "Orders",
                  style: AppTextStyle.bigHeader,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
