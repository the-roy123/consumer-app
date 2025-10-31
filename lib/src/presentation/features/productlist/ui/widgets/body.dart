import 'package:dailymoo/src/presentation/features/productlist/controller/productlist.dart';
import 'package:flutter/material.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import 'allbody.dart';
import 'buildcategory.dart';
import 'pagetitel.dart';
import 'productbody.dart';

class Body extends StatelessWidget {
  final ProductListController controller;
  final ItemScrollController tabScrollController;
  final GlobalKey<ScaffoldState> scaffoldKey;
  const Body({
    Key? key,
    required this.controller,
    required this.tabScrollController,
    required this.scaffoldKey,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageTitel(),
            SizedBox(
              height: 40,
              child: ScrollablePositionedList.builder(
                physics: BouncingScrollPhysics(),
                itemScrollController: tabScrollController,
                scrollDirection: Axis.horizontal,
                itemCount: controller.category.length,
                padding: EdgeInsets.zero,
                initialScrollIndex: controller.selectedIndex,
                itemBuilder: (context, index) {
                  return BuildCategory(
                    controller: controller,
                    index: index,
                    tabScrollController: tabScrollController,
                  );
                },
              ),
            ),
            (controller.category[controller.ind] == "All")
                ? AllBody(scaffoldKey: scaffoldKey, controller: controller)
                : ProductBody(controller: controller, scaffoldKey: scaffoldKey),
          ],
        ),
      ],
    );
  }
}
