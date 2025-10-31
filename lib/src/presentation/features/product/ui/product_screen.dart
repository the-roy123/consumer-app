import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/infrastructure/models/modify_subscription.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/presentation/features/auth/ui/auth_router.dart';
import 'package:dailymoo/src/presentation/features/subscription/ui/subscription_screen.dart';
import 'package:dailymoo/src/presentation/shared/fade_animation.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';

import 'package:dough/dough.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:velocity_x/velocity_x.dart';

class ProductScreen extends StatefulWidget {
  final dynamic product;
  //final Map<String, dynamic> description;

  const ProductScreen({
    Key? key,
    this.product,
  }) : super(key: key);

  @override
  _ProductScreenState createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  Map traits = {};
  var screenRatio;
  ModifySubscription status = new ModifySubscription();
  late SharedPreferences prefs;
  String at = "";
  String tat = "";
  String cutoff = "";
  Product product = new Product();
  String productStatus = "";
  late Nutrition nutrition;

  @override
  void initState() {
    super.initState();
    product = widget.product;
    print(widget.product?.nutrition);
    nutrition = widget.product?.nutrition;

    if (nutrition.calcium != "N/A" &&
        nutrition.protein != "N/A" &&
        nutrition.fat != "N/A") {
      traits = {
        0: ['assets/products/traits/calcium.png', nutrition.calcium],
        1: ['assets/products/traits/protein.png', nutrition.protein],
        2: ['assets/products/traits/fat.png', nutrition.fat]
      };
    }

    // Map<String, dynamic> props = {
    //   "name": product.name,
    //   "pid": product.id,
    //   "package": product.package,
    // };
  }

  Future _loginDialog(BuildContext context) async {
    if (at.isEmpty || at == '') {
      Get.to(() => AuthRouter(
            path: '/products',
            args: product,
          ));
    } else {
      Get.to(
        () => SubscriptionScreen(
          screenRatio: 0.0,
          product: product,
          cutoff: cutoff,
        ),
      );
    }
  }

  Future _getFirstSubscriber() async {
    prefs = await SharedPreferences.getInstance();
    at = prefs.getString('at') ?? '';
    tat = prefs.getString('tat') ?? '';
    cutoff = prefs.getString("cutoff") ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.off(() => GlobalNavBar(index: 1));
        return false;
      },
      child: Scaffold(
        body: Container(
          child: Stack(
            children: [
              Positioned(
                top: -50,
                left: -70,
                child: FadeAnimation(
                  delay: 0.5,
                  child: _roundedCurve(),
                ),
              ),
              SafeArea(
                bottom: false,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Flexible(
                      flex: 5,
                      child: _upperRow(context),
                    ),
                    Flexible(
                      flex: 7,
                      fit: FlexFit.tight,
                      child: FadeAnimation(delay: 0.4, child: _details()),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: FadeAnimation(
                  delay: 0.7,
                  child: totalCard(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget totalCard() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () async {
            // FirebaseAnalytics()
            //     .logEvent(name: "P${product.id}_SubscriptionClick");
            await _getFirstSubscriber();

            _loginDialog(context);
          },
          child: Container(
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: AppColor.primaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, -15),
                  blurRadius: 20,
                  color: Colors.grey.withOpacity(0.15),
                )
              ],
            ),
            child: SafeArea(
              top: false,
              left: false,
              right: false,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 20,
                ),
                child: AutoSizeText(
                  product.isBundle ? 'ORDER' : 'SUBSCRIBE',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                  maxLines: 1,
                ),
              ),
            ),
          ),
        ),
        // Platform.isIOS
        //     ? Container(
        //         height: 16,
        //         color: PRIMARY_COLOR,
        //       )
        //     : SizedBox(),
      ],
    );
  }

  Widget _roundedCurve() {
    return Container(
      height: context.screenHeight * 0.5,
      width: context.screenWidth * 0.8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(
            100,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.08),
          ),
          BoxShadow(
            color: Colors.white,
            spreadRadius: -50.0,
            blurRadius: 50.0,
          ),
        ],
      ),
    );
  }

  Widget _traits(int index, String image, String text) {
    return Column(
      children: [
        Container(
          height: 30,
          width: 30,
          decoration: BoxDecoration(
            color: Colors.white,
            image: DecorationImage(
              image: AssetImage(image),
              //fit: BoxFit.fill,
            ),
            shape: BoxShape.circle,
            border: Border.all(
              width: 2.0,
              color: Colors.grey.withOpacity(0.2),
            ),
          ),
        ),
        4.heightBox,
        text.text.ellipsis.color(Colors.grey).bold.size(12).make(),
        6.heightBox,
      ],
    );
  }

  Widget _upperRow(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 0,
        vertical: 20,
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                icon: Icon(
                  Icons.arrow_back_ios,
                  color: AppColor.darkText,
                ),
                onPressed: () => Get.off(() => GlobalNavBar(index: 1)),
              ),
              Text(
                product.category!,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColor.darkText,
                  fontSize: 26,
                ),
              ),
            ],
          ),
          Flexible(
            child: _imgTraitRow(product.pname!),
          ),
        ],
      ),
    );
  }

  Widget _imgTraitRow(String title) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 6,
          child: Align(
            alignment: Alignment.topLeft,
            child: Row(
              children: [
                Container(
                  height: context.screenWidth / 1.8,
                  width: context.screenWidth / 1.8,
                  child: PressableDough(
                    child: Hero(
                      tag: title,
                      child: CachedNetworkImage(
                        imageUrl: "${ApiService.ASSETS_API}${product.icon}",
                        placeholder: (context, url) =>
                            Image.asset("assets/icons/placeholder.png"),
                        errorWidget: (context, url, error) => Icon(Icons.error),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Visibility(
            visible: !product.isBundle,
            child: traits.isNotEmpty
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Flexible(
                        flex: 13,
                        child: ListView.builder(
                          controller:
                              new ScrollController(keepScrollOffset: false),
                          shrinkWrap: true,
                          itemCount: traits.length,
                          itemBuilder: (BuildContext context, int index) {
                            return _traits(
                                index, traits[index][0], traits[index][1]);
                          },
                        ),
                      ),
                      Flexible(
                        flex: 1,
                        child: Text(
                          product.nutritionUnit,
                          //product.package!.contains('g') ? '*per 100g' : '* per 100ml',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12.0,
                          ),
                        ),
                      ),
                    ],
                  )
                : SizedBox(),
          ),
        ),
      ],
    );
  }

  Widget _details() {
    return NotificationListener<OverscrollIndicatorNotification>(
      // ignore: missing_return
      onNotification: (overscroll) {
        overscroll.disallowIndicator();
        return true;
      },
      child: ListView(
        shrinkWrap: true,
        physics: ClampingScrollPhysics(),
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: 10,
              left: 10,
            ),
            child: ListTile(
              title: AutoSizeText(
                product.name!,
                style: TextStyle(
                  color: AppColor.darkText,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                //maxFontSize: 16,
                maxLines: 3,
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${product.package}",
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 12,
                    ),
                  ),
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.currency_rupee,
                        size: 20, // Adjust the size as needed
                        color: AppColor.darkText,
                      ),
                      // Adds a small space between the icon and the text
                      Text(
                        "${product.price}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColor.darkText,
                          fontSize: 22,
                        ),
                      ),
                    ],
                  ),
                  Visibility(
                    visible: int.parse(product.price!) <
                        int.parse(product.baseprice),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.currency_rupee,
                          size: 18, // Adjust the size as needed
                          color: Colors.grey[500],
                        ),
                        SizedBox(
                            width:
                                4), // Adds a small space between the icon and the text
                        Text(
                          "${product.baseprice}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[500],
                            fontSize: 18,
                            decoration: TextDecoration.lineThrough,
                            decorationThickness: 2.0,
                            decorationColor: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          _description(product.description!),
          SizedBox(
            height: 80,
          ),
        ],
      ),
    );
  }

  Widget _description(String description) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(10),
        ),
      ),
      padding: EdgeInsets.only(
        left: 30,
      ),
      child: AutoSizeText(
        description,
        style: TextStyle(
          color: AppColor.darkText,
          fontSize: 13,
        ),
      ),
    );
  }
}
