import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/presentation/features/home/controller/home.dart';
import 'package:dailymoo/src/presentation/features/home/ui/widgets/categorycard.dart';
import 'package:flutter/material.dart';

import 'subscriptionlist.dart';

class OldUserGrid extends StatelessWidget {
  final HomeController controller;
  const OldUserGrid({required this.controller});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          AutoSizeText(
            "Subscribe to new products",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColor.darkText,
              fontSize: 15,
            ),
            maxLines: 1,
          ),
          Container(
            height: 150,
            child: ListView.builder(
              itemCount: controller.category.length,
              shrinkWrap: true,
              physics: BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics()),
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.only(right: 12),
              itemBuilder: (context, index) {
                return CategoryCard(
                  controller: controller,
                  index: index,
                  title: controller.category[index].name ?? "",
                  image: (controller.category[index].icon == null)
                      ? AppConstants.DEFAULT_IMAGE
                      : "${ApiService.ASSETS_API}${controller.category[index].icon}",
                );
              },
            ),
          ),
          AutoSizeText(
            "Your current weekly subscription",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColor.darkText,
              fontSize: 15,
            ),
            maxLines: 1,
          ),
          SizedBox(height: 10),
          ListView.builder(
            itemCount: 7,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return (controller.subscriptionMap[index]?.length != null)
                  ? SubScriptionList(
                      controller: controller,
                      dayList: controller.subscriptionMap[index]!,
                      i: index,
                    )
                  : SizedBox();
            },
          ),
        ],
      ),
    );
  }
}
