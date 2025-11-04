import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/customvalidator.dart';
import 'package:dailymoo/src/core/providers/region.provider.dart';
import 'package:dailymoo/src/core/styles.dart';
import 'package:dailymoo/src/infrastructure/models/customer_profile.dart';
import 'package:dailymoo/src/presentation/features/home/controller/home.dart';
import 'package:dailymoo/src/presentation/features/notification/ui/notification_screen.dart';
import 'package:dailymoo/src/presentation/features/selectcity/ui/select_city.dart';
import 'package:dailymoo/src/presentation/features/wallet/ui/widgets/cashfree_wallet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TitelText extends StatelessWidget {
  final String name;
  final Function() loginModel;
  final HomeController controller;
  const TitelText({
    Key? key,
    required this.name,
    required this.loginModel,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final RegionProvider regionProvider = context.read<RegionProvider>();
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 20,
      ),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  text: "Hi ",
                  style: GoogleFonts.poppins(
                    textStyle: AppTextStyle.smallHeader.copyWith(
                      fontSize: 18.0,
                    ),
                  ),
                  children: [
                    TextSpan(
                      text: name.trim().split(" ").first,
                      style: GoogleFonts.poppins(
                        textStyle: AppTextStyle.smallHeader.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  print("Address: ${regionProvider.currentRegion!.name}");
                  Get.to(() => SelectCityScreen(isQuickLogin: false));
                },
                child: Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 18,
                      color: AppColor.primaryColor,
                    ),
                    Text(
                      !(AppValidator.isNullOrBlank(controller.address))
                          ? controller.address
                          : "Select Location",
                      style: GoogleFonts.poppins(
                        textStyle: AppTextStyle.title.copyWith(
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          Spacer(),
          GestureDetector(
            onTap: () {
              if (controller.hasAccessToken) {
                Get.to(
                    () => CFWalletScreen(customerProfile: CustomerProfile()));
              } else {
                loginModel();
              }
            },
            child: Container(
              // padding: EdgeInsets.zero,
              // elevation: 4,
              // shape: CircleBorder(),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(40)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    //spreadRadius: ScreenUtil().setWidth(2),
                    blurRadius: 4,
                    offset: Offset(0, 0), // changes position of shadow
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.all(10),
                child: SvgPicture.asset(
                  "assets/svg/menu/wallet.svg",
                  height: 25,
                  width: 25,
                ),
              ),
            ),
          ),
          SizedBox(
            width: 10,
          ),
          GestureDetector(
            onTap: () {
              if (controller.hasAccessToken) {
                Get.to(() => NotificationScreen());
              } else {
                loginModel();
              }
            },
            child: Container(
              // padding: EdgeInsets.zero,
              // elevation: 4,
              // shape: CircleBorder(),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(40)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    //spreadRadius: ScreenUtil().setWidth(2),
                    blurRadius: 4,
                    offset: Offset(0, 0), // changes position of shadow
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.all(10),
                child: SvgPicture.asset(
                  "assets/svg/others/notification-active.svg",
                  height: 25,
                  width: 25,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
