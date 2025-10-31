import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/productlist/ui/widgets/mealview.dart';
import 'package:dailymoo/src/presentation/features/productrecommend/controller/productrecommend.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';

import 'package:dailymoo/src/presentation/shared/product_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';

class ProductRecommendScreen extends StatefulWidget {
  final String message;
  final String doj;

  const ProductRecommendScreen({
    Key? key,
    required this.message,
    required this.doj,
  }) : super(key: key);
  @override
  _ProductRecommendScreenState createState() => _ProductRecommendScreenState();
}

class _ProductRecommendScreenState extends State<ProductRecommendScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  final InAppReview inAppReview = InAppReview.instance;
  DateFormat format = DateFormat('yyyy-MM-dd');
  GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
    Future.delayed(Duration.zero, () {
      context.read<ProductRecommendController>().initValue();
      context.read<ProductRecommendController>().getHiveData();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<Widget?> rateAppDialog() {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              10,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                "assets/lottie/rate_app.json",
                height: 150,
                width: 150,
              ),
              Text(
                "Let us know how we are doing!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColor.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              20.heightBox,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        await context
                            .read<ProductRecommendController>()
                            .setNeverShowValue(true);

                        Navigator.pop(context);
                      },
                      child: Center(
                        child: Text(
                          "Never",
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        await context
                            .read<ProductRecommendController>()
                            .setLaterDate(format.format(DateTime.now()));
                        Navigator.pop(context);
                      },
                      child: Center(
                        child: Text(
                          "Later",
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                      child: ElevatedButton(
                    onPressed: () async {
                      await context
                          .read<ProductRecommendController>()
                          .setReviewValue(true);
                      if (await inAppReview.isAvailable()) {
                        inAppReview.requestReview();
                      } else {
                        inAppReview.openStoreListing(appStoreId: "1441966280");
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(80, 40),
                      backgroundColor: AppColor.primaryColor,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "Rate Us",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  )),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.offAll(() => GlobalNavBar(index: 0));
        return true;
      },
      child: Scaffold(
        key: _scaffoldKey,
        body: Container(
          child: Container(
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/background_image.png"),
                fit: BoxFit.fill,
              ),
            ),
            child: SafeArea(
              child: ListView(
                children: [
                  20.heightBox,
                  Lottie.asset(
                    "assets/lottie/successful.json",
                    height: 150,
                    width: 150,
                    controller: _controller,
                    onLoaded: (composition) {
                      // Configure the AnimationController with the duration of the
                      // Lottie file and start the animation.
                      _controller
                        ..duration = composition.duration
                        ..forward();
                    },
                  ),
                  Text(
                    widget.message,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                  20.heightBox,
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Get.offAll(() => GlobalNavBar());
                        },
                        child: Container(
                          height: 40,
                          width: 60,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.all(
                              Radius.circular(20),
                            ),
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(0, 6),
                                blurRadius: 6,
                                color: Colors.grey.shade400,
                              )
                            ],
                          ),
                          child: Icon(
                            Icons.home,
                            color: AppColor.primaryColor,
                          ),
                        ),
                      ),
                      15.widthBox,
                      GestureDetector(
                        onTap: () {
                          Get.offAll(() => GlobalNavBar(index: 2));
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColor.primaryColor,
                            borderRadius: BorderRadius.all(
                              Radius.circular(20),
                            ),
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(0, 6),
                                blurRadius: 6,
                                color: Colors.grey.shade400,
                              )
                            ],
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(4.0),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                "Manage Subscriptions",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  20.heightBox,
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20,
                    ),
                    child: Text(
                      "Recommended for you",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  20.heightBox,
                  Consumer<ProductRecommendController>(
                    builder: (context, controller, child) => GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.7,
                      ),
                      itemCount: (controller.products.isNotEmpty)
                          ? controller.products.length
                          : 4,
                      itemBuilder: (context, index) {
                        if (controller.products.isEmpty) {
                          return ProductShimmer();
                        }
                        return MealsView(
                          scaffoldKey: _scaffoldKey,
                          p: controller.products[index],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
