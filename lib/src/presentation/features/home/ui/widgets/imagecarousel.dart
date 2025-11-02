import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/features/addmoney/ui/add_money_screen.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/views/address_page.dart';
import 'package:dailymoo/src/presentation/features/help/ui/widegts/help_screen.dart';
import 'package:dailymoo/src/presentation/features/home/controller/home.dart';
import 'package:dailymoo/src/presentation/features/newcheckout/controller/newcheckout.dart';
import 'package:dailymoo/src/presentation/features/offers/ui/offerdetails.dart';
import 'package:dailymoo/src/presentation/features/phoneauth/ui/phoneauth.dart';
import 'package:dailymoo/src/presentation/features/product/ui/product_screen.dart';
import 'package:dailymoo/src/presentation/features/productlist/controller/productlist.dart';
import 'package:dailymoo/src/presentation/features/profileoffer/ui/offers_screen.dart';
import 'package:dailymoo/src/presentation/features/referral/ui/referral_screen.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class ImageCarousel extends StatelessWidget {
  final HomeController controller;
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();
  ImageCarousel({required this.controller});

  @override
  Widget build(BuildContext context) {
    var controller1 = context.read<NewCheckoutController>();
    return CarouselSlider.builder(
      options: CarouselOptions(
        enlargeCenterPage: true,
        enableInfiniteScroll: false,
        autoPlayInterval: Duration(seconds: 5),
        autoPlayAnimationDuration: Duration(milliseconds: 300),
        initialPage: 0,
        autoPlay: true,
        viewportFraction: 0.95,
        aspectRatio: 2060 / 868,
      ),
      itemCount: controller.namedOffer.length,
      itemBuilder: (BuildContext context, int i, _) {
        var namedOffer = controller.namedOffer[i];
        return _CarouselItem(
            namedOffer: namedOffer,
            onTap: () async {
              String? _accessToken = await _sharedPreferencesService
                  .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
              // product/25
              // namedOffer.target.toString();
              String TargetValue = namedOffer.target.toString();
              List<String> data = TargetValue.split('/');
              String target = "/" + data[0];
              print('TargetValue ${target}');
              if (_accessToken.toString().isEmpty && target == "/help") {
                Get.to(
                  () => HelpScreen(
                    username: "",
                    email: "",
                    cno: "",
                  ),
                );
              } else if (_accessToken.toString().isEmpty &&
                  target == "/product") {
                String? productId = data[1];
                if (productId.isNotEmpty) {
                  ProductListController productController =
                      context.read<ProductListController>();
                  await productController.getHiveProducts(
                      index: 0, catName: "");
                  Product? targetProduct;
                  for (var categoryProducts
                      in productController.categoryProduct) {
                    if (categoryProducts.products != null) {
                      for (var product in categoryProducts.products!) {
                        if (product.id == productId) {
                          targetProduct = product;
                          break;
                        }
                      }
                      if (targetProduct != null) break;
                    }
                  }
                  if (targetProduct != null) {
                    print('IdOfProd ${targetProduct}');
                    Get.to(() => ProductScreen(product: targetProduct));
                  }
                }
              } else if (_accessToken.toString().isEmpty &&
                  target == "/category") {
                String categoryName = data[1];
                if (categoryName.isNotEmpty) {
                  ProductListController controller =
                      context.read<ProductListController>();
                  await controller.getHiveProducts(
                      index: 0, catName: categoryName);
                  int categoryIndex = controller.category.indexOf(categoryName);
                  print('CategoryIndex ${categoryIndex}');
                  if (categoryIndex != -1) {
                    Get.offAll(() => GlobalNavBar(
                          index: 1,
                          cIndex: categoryIndex,
                          catName: categoryName,
                        ));
                  }
                }
              } else if (_accessToken.toString().isEmpty) {
                Get.to(
                  () => PhoneAuthScreen(
                    path: "/profile",
                    args: "",
                  ),
                )!
                    .then((value) => GlobalNavBar(index: 0));
              }

              // IF TOKEN PRESENT
              if (_accessToken.toString().isNotEmpty) {
                if (target == "/address") {
                  Get.to(() => AddressPage())!
                      .then((value) => GlobalNavBar(index: 0));
                } else if (target == "/product") {
                  String? productId = data[1];
                  print("ProduuctId ${productId}");
                  if (productId.isNotEmpty) {
                    print('coming here');
                    ProductListController productController =
                        context.read<ProductListController>();
                    await productController.getHiveProducts(
                        index: 0, catName: "");
                    Product? targetProduct;
                    for (var categoryProducts
                        in productController.categoryProduct) {
                      if (categoryProducts.products != null) {
                        for (var product in categoryProducts.products!) {
                          if (product.id == productId) {
                            targetProduct = product;
                            break;
                          }
                        }
                        if (targetProduct != null) break;
                      }
                    }
                    if (targetProduct != null) {
                      print('IdOfProd ${targetProduct}');
                      Get.to(() => ProductScreen(product: targetProduct));
                    } else {
                      print('IdOfProd ${targetProduct}');
                    }
                  }
                } else if (target == "/category") {
                  String categoryName = data[1];
                  if (categoryName.isNotEmpty) {
                    ProductListController controller =
                        context.read<ProductListController>();
                    await controller.getHiveProducts(
                        index: 0, catName: categoryName);
                    int categoryIndex =
                        controller.category.indexOf(categoryName);
                    print('CategoryIndex ${categoryIndex}');
                    if (categoryIndex != -1) {
                      Get.offAll(() => GlobalNavBar(
                            index: 1,
                            cIndex: categoryIndex,
                            catName: categoryName,
                          ));
                    }
                  }
                } else if (target == "/wallet") {
                  await controller1.getWalletBalance();
                  if (controller1.walletBalance.chip?.isNotEmpty == true) {
                    Get.to(() =>
                        AddMoneyScreen(wallet: controller1.walletBalance));
                  } else {
                    Fluttertoast.showToast(
                        msg: "Wallet not ready. Please wait.");
                  }
                } else if (target == "/offer") {
                  Get.to(() => OffersScreen(doj: ""));
                } else if (target == "/help") {
                  Get.to(
                    () => HelpScreen(
                      username: "",
                      email: "",
                      cno: "",
                    ),
                  );
                } else if (target == "/referral") {
                  Get.to(() => ReferralScreen(
                        referral: "",
                        isRegistered: false,
                        reftext: "",
                        refsend: "",
                        refterm: "",
                        username: "",
                        reflinktitle: "",
                        reflinkicon: "",
                        reflinkdesc: "",
                        redirecturl: "",
                        reficon: "",
                      ));
                }
              }
            });
      },
    );
  }
}

class _CarouselItem extends StatefulWidget {
  final dynamic namedOffer;
  final VoidCallback onTap;
  const _CarouselItem({
    required this.namedOffer,
    required this.onTap,
  });

  @override
  State<_CarouselItem> createState() => _CarouselItemState();
}

class _CarouselItemState extends State<_CarouselItem> {
  bool _imageLoaded = false;

  @override
  Widget build(BuildContext context) {
    Future<Widget?> _showSheet(
      BuildContext context,
      String url,
      String key,
      String description,
      String image,
      String title,
    ) {
      return showModalBottomSheet(
        isScrollControlled: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(
              10,
            ),
            topRight: Radius.circular(
              10,
            ),
          ),
        ),
        context: context,
        builder: (BuildContext context) {
          return OffersDetails(
            url: url,
            keyword: key,
            description: description,
            image: image,
            title: title,
          );
        },
      );
    }

    final pos = widget.namedOffer.position;
    final double? top = pos?.top?.toDouble();
    final double? left = pos?.left?.toDouble();
    final double? right = pos?.right?.toDouble();
    final double? bottom = pos?.bottom?.toDouble();

    return Stack(
      children: [
        GestureDetector(
          onTap: widget.onTap,
          child: CachedNetworkImage(
            imageUrl: "${ApiService.ASSETS_API}${widget.namedOffer.icon}",
            placeholder: (context, url) => Image.asset(
              "assets/icons/placeholder.png",
            ),
            imageBuilder: (context, imageProvider) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) {
                  setState(() {
                    _imageLoaded = true;
                  });
                }
              });

              return Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 10,
                ),
                child: Card(
                  margin: EdgeInsets.zero,
                  color: Colors.transparent,
                  elevation: 8,
                  shadowColor: Colors.black38,
                  child: Container(
                    margin: EdgeInsets.zero,
                    padding: EdgeInsets.zero,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          10,
                        ),
                      ),
                      image: DecorationImage(
                        image: imageProvider,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ),
              );
            },
            errorWidget: (context, url, error) {
              // Image failed to load
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) {
                  setState(() {
                    _imageLoaded = false;
                  });
                }
              });

              return Container(
                child: Image.asset(
                  "assets/icons/placeholder.png",
                ),
              );
            },
          ),
        ),
        if (_imageLoaded &&
            (top != null || left != null || right != null || bottom != null))
          Positioned(
            top: top,
            left: left,
            right: right,
            bottom: bottom,
            child: TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.black,
              ),
              onPressed: () {
                print('Position ${top} ${left} ${right} ${bottom}');
                _showSheet(
                  context,
                  "${ApiService.OFFERS_TERMS}${widget.namedOffer.name!.toLowerCase()}",
                  widget.namedOffer.name!.toLowerCase(),
                  widget.namedOffer.description!,
                  "${ApiService.ASSETS_API}${widget.namedOffer.icon}",
                  widget.namedOffer.title!,
                );
              },
              child: Text(
                'Click Here\n*T & C Apply',
                style: TextStyle(fontSize: 5, height: 0.9),
                maxLines: 2,
              ),
            ),
          )
      ],
    );
  }
}
