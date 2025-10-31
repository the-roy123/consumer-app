import 'package:dailymoo/src/core/app_color.dart';
import 'package:flutter/material.dart';

class TitelText extends StatelessWidget {
  const TitelText({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 20,
        horizontal: 10,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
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
                "add",
                style: TextStyle(
                  color: AppColor.darkText,
                  fontSize: 18,
                ),
              ),
              Text(
                "Subscription",
                style: TextStyle(
                  color: AppColor.darkText,
                  fontWeight: FontWeight.bold,
                  fontSize: 21,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
