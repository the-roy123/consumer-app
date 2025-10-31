import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/presentation/features/productlist/controller/productlist.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

import 'mealview.dart';

class AllBody extends StatelessWidget {
  final ProductListController controller;
  final GlobalKey<ScaffoldState> scaffoldKey;
  const AllBody({
    Key? key,
    required this.controller,
    required this.scaffoldKey,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: controller.categoryProduct.length,
        itemBuilder: (context, i) {
          List<Category> catProd = controller.categoryProduct;
          var cat = catProd[i];
          return ListView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: "${cat.name}"
                    .text
                    .size(16)
                    .color(Colors.black54)
                    .bold
                    .make(),
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.60,
                ),
                itemCount:
                    (controller.product.isNotEmpty) ? cat.products!.length : 0,
                itemBuilder: (context, index) {
                  return MealsView(
                    scaffoldKey: scaffoldKey,
                    p: cat.products![index],
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
