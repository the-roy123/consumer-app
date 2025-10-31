import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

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
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Flexible(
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
            SizedBox(width: 10),
            Flexible(
              flex: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  10.heightBox,
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: AutoSizeText(
                          "${product.package} pack",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                          maxLines: 1,
                        ),
                      ),
                      Expanded(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.currency_rupee,
                              color: AppColor.primaryColor,
                              size: 20,
                            ),
                            AutoSizeText(
                              "${product.price}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColor.primaryColor,
                                fontSize: 20,
                              ),
                              maxLines: 1,
                            ),
                          ],
                        ),
                      ),
                      Visibility(
                        visible: int.parse(product.price!) <
                                int.parse(product.baseprice) &&
                            cutoff,
                        child: Expanded(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.currency_rupee,
                                color: Colors.black54,
                                size: 18,
                              ),
                              AutoSizeText(
                                "${product.baseprice}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black54,
                                  fontSize: 18,
                                  decoration: TextDecoration.lineThrough,
                                  decorationColor: Colors.black54,
                                  decorationThickness: 2.5,
                                ),
                                maxLines: 1,
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
