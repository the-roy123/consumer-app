import 'package:flutter/material.dart';

import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/productlist/controller/productlist.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class BuildCategory extends StatelessWidget {
  final ProductListController controller;
  final ItemScrollController tabScrollController;
  final int index;
  const BuildCategory({
    Key? key,
    required this.controller,
    required this.index,
    required this.tabScrollController,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.updateSelectedIndex(index);
        controller.updateInd(index);
        tabScrollController.scrollTo(
          index: controller.selectedIndex,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOutCubic,
        );
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: controller.selectedIndex == index
            ? Container(
                margin: EdgeInsets.only(bottom: 7),
                padding: EdgeInsets.only(top: 2),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor,
                  borderRadius: BorderRadius.all(
                    Radius.circular(10.0),
                  ),
                  border: Border.all(color: AppColor.primaryColor),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                        color: Colors.grey.withOpacity(0.4),
                        offset: Offset(3.0, 3.0),
                        blurRadius: 4.0),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    controller.category[index],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ),
              )
            : Column(
                // shrinkWrap: true,
                // physics: NeverScrollableScrollPhysics(),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    controller.category[index],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                  Flexible(
                    child: Container(
                      margin: EdgeInsets.only(
                        top: 5,
                      ),
                      width: 30,
                      height: 2,
                      color: AppColor.primaryColor,
                    ),
                  )
                ],
              ),
      ),
    );
  }
}
