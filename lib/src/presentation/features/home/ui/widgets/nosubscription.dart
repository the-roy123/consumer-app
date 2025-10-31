import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/presentation/features/home/controller/home.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

import 'categorycard.dart';

class NoSubScription extends StatelessWidget {
  final HomeController controller;
  const NoSubScription({required this.controller});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          10.heightBox,
          AutoSizeText(
            "Subscribe to products",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColor.darkText,
              fontSize: 15,
            ),
            maxLines: 1,
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 30),
            itemCount: controller.category.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio: 0.75,
              crossAxisCount: 2,
              crossAxisSpacing: 20,
            ),
            controller: new ScrollController(keepScrollOffset: false),
            itemBuilder: (context, index) {
              return CategoryCard(
                controller: controller,
                image: (controller.category[index].icon == null)
                    ? AppConstants.DEFAULT_IMAGE
                    : "${ApiService.ASSETS_API}${controller.category[index].icon}",
                title: controller.category[index].name!,
                index: index,
              );
            },
          ),
        ],
      ),
    );
  }
}
