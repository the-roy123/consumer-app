import 'package:dailymoo/src/core/styles.dart';
import 'package:flutter/material.dart';

class PageTitel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "moo",
            style: AppTextStyle.smallHeader,
          ),
          Text(
            "Range",
            style: AppTextStyle.bigHeader,
          ),
        ],
      ),
    );
  }
}
