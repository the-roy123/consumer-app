import 'package:dailymoo/src/core/app_color.dart';
import 'package:flutter/material.dart';

class Titel extends StatelessWidget {
  const Titel({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 10,
        top: 10,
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
          Text(
            "Checkout",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColor.darkText,
              fontSize: 26,
            ),
          ),
        ],
      ),
    );
  }
}
