import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/styles.dart';
import 'package:flutter/material.dart';

class PageTitel extends StatelessWidget {
  const PageTitel({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 20,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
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
                "offers",
                style: AppTextStyle.smallHeader,
              ),
              Text(
                "& Rewards",
                style: AppTextStyle.bigHeader,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
