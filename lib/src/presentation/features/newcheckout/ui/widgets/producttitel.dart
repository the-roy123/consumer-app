import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:flutter/material.dart';

class ProductTitel extends StatelessWidget {
  final Product product;
  final bool cutoff;
  const ProductTitel({
    Key? key,
    required this.product,
    required this.cutoff,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20,
        ),
        child: Card(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 2,
                child: Hero(
                  tag: product.pname!,
                  child: CachedNetworkImage(
                    imageUrl: "${ApiService.ASSETS_API}${product.icon}",
                    placeholder: (context, url) =>
                        Image.asset("assets/icons/placeholder.png"),
                    errorWidget: (context, url, error) => Icon(Icons.error),
                  ),
                ),
              ),
              SizedBox(width: 20),
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AutoSizeText(
                      "${product.name}",
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                    ),
                    AutoSizeText(
                      "${product.package}",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                    ),
                    // Consumer<NewCheckoutController>(
                    //     builder: (context, addController, _) {
                    //   return AutoSizeText(
                    //     // updatePrice(int price) {product.price=price},
                    //     "₹${product.price}",

                    //     // addController.selectedAddress!.is_office_provided ==
                    //     //         true
                    //     //     ? "₹${addController.selectedAddress!.price}"
                    //     //     : "₹${addController.selectedAddress!.price}",
                    //     style: TextStyle(
                    //       fontWeight: FontWeight.bold,
                    //       color: AppColor.primaryColor,
                    //       fontSize: 18,
                    //     ),
                    //     maxLines: 1,
                    //   );
                    // }),
                    Row(
                      children: [
                        Icon(
                          Icons.currency_rupee,
                          color: AppColor.primaryColor,
                          size: 18, // You can adjust the size as needed
                        ),
                        SizedBox(
                            width:
                                5), // Add some spacing between the icon and the price
                        AutoSizeText(
                          "${product.price}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColor.primaryColor,
                            fontSize: 18,
                          ),
                          maxLines: 1,
                        ),
                      ],
                    ),

                    Visibility(
                      visible: cutoff &&
                          int.parse(product.price!) <
                              int.parse(product.baseprice),
                      child: Row(
                        children: [
                          Icon(
                            Icons.currency_rupee,
                            color: Colors.black54,
                            size: 18, // Adjust the icon size as needed
                          ),
                          SizedBox(
                              width: 5), // Add spacing between icon and text
                          AutoSizeText(
                            "${product.baseprice}",
                            style: TextStyle(
                              color: Colors.black54,
                              decoration: TextDecoration.lineThrough,
                              decorationColor: Colors.black54,
                              decorationThickness: 1.5,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
