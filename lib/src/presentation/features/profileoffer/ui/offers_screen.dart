import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/presentation/features/profileoffer/controller/profileoffer.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:dailymoo/src/presentation/shared/routeaware.dart';
import 'package:flutter/material.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';

import 'widgets/headers.dart';
import 'widgets/imagecarousel.dart';
import 'widgets/scratchgrid.dart';

class OffersScreen extends StatefulWidget {
  final String doj;

  const OffersScreen({Key? key, required this.doj}) : super(key: key);
  @override
  _OffersScreenState createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> with RouteAwareAnalytics {
  final InAppReview inAppReview = InAppReview.instance;
  DateFormat format = DateFormat('yyyy-MM-dd');

  @override
  AnalyticsRoute get route => AnalyticsRoute.offer;

  @override
  void initState() {
    super.initState();
    //CleverTapPlugin.recordScreenView("Rewards Screen");
    Future.delayed(Duration.zero, () {
      context.read<ProfileOfferController>().getScartchCard();
      context.read<ProfileOfferController>().getOffers();
      context
          .read<ProfileOfferController>()
          .setProfile(doj: widget.doj, rateApp: rateAppDialog);
    });
  }

  Future<Widget?> rateAppDialog() {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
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
                        context
                            .read<ProfileOfferController>()
                            .setNeverShow(true);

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
                            .read<ProfileOfferController>()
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
                  // SizedBox(
                  //   width: 16,
                  // ),
                  Expanded(
                      child: ElevatedButton(
                    onPressed: () async {
                      if (await inAppReview.isAvailable()) {
                        inAppReview.requestReview();
                        await context
                            .read<ProfileOfferController>()
                            .setReview(true);
                      } else {
                        inAppReview.openStoreListing(appStoreId: "1441966280");
                        await context
                            .read<ProfileOfferController>()
                            .setReview(true);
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
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_image.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: Consumer<ProfileOfferController>(
            builder: (context, controller, child) {
              return controller.appState == AppState.Busy
                  ? Loader()
                  : ListView(
                      physics: BouncingScrollPhysics(),
                      children: [
                        PageHeader(
                          shouldPop: true,
                          subHeader: 'offers',
                          header: '& Rewards',
                        ),
                        Headers(name: "Recommended For You"),
                        20.heightBox,
                        ImageCarousel(controller: controller),
                        20.heightBox,
                        Headers(name: "Your Rewards"),
                        20.heightBox,
                        ScrachGrid(controller: controller)
                      ],
                    );
            },
          ),
        ),
      ),
    );
  }
}
