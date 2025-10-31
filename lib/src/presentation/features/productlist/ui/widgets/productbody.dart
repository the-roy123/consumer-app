import 'package:flutter/material.dart';

import 'package:dailymoo/src/presentation/features/productlist/controller/productlist.dart';

import 'mealview.dart';

class ProductBody extends StatelessWidget {
  final ProductListController controller;
  final GlobalKey<ScaffoldState> scaffoldKey;
  const ProductBody({
    Key? key,
    required this.controller,
    required this.scaffoldKey,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Padding(
        padding: EdgeInsets.only(top: 10),
        child: GridView.builder(
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.65,
          ),
          itemCount: (controller.product.isNotEmpty)
              ? controller.categoryProduct[controller.selectedIndex - 1]
                  .products!.length
              : 0,
          itemBuilder: (context, index) {
            return MealsView(
              scaffoldKey: scaffoldKey,
              p: controller.categoryProduct[controller.selectedIndex - 1]
                  .products![index],
            );
          },
        ),
      ),
    );
  }
}
