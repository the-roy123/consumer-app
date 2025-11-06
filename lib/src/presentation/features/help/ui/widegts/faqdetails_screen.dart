import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/infrastructure/models/customer_profile.dart';
import 'package:dailymoo/src/infrastructure/models/faq_model.dart';
import 'package:dailymoo/src/presentation/features/address/ui/address_screen.dart';
import 'package:dailymoo/src/presentation/features/help/ui/widegts/help_screen.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/views/address_page.dart';
import 'package:dailymoo/src/presentation/features/profileoffer/ui/offers_screen.dart';
import 'package:dailymoo/src/presentation/features/profilesettings/controller/profilesetting.dart';
import 'package:dailymoo/src/presentation/features/recentsubscription/ui/recent_subscription.dart';
import 'package:dailymoo/src/presentation/features/referral/ui/referral_screen.dart';
import 'package:dailymoo/src/presentation/features/vacation/ui/vacations_screen.dart';
import 'package:dailymoo/src/presentation/features/wallet/ui/widgets/cashfree_wallet.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class FaqDetails extends StatelessWidget {
  final String title;
  final List<Content?> content;

  const FaqDetails({Key? key, required this.title, required this.content})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    //CleverTapPlugin.recordScreenView("FAQ $title Screen");
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_image.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: ListView(children: [_titleText(context), _body()]),
        ),
      ),
    );
  }

  Widget _titleText(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 20, top: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
            icon: Icon(Icons.arrow_back_ios, color: AppColor.darkText),
            onPressed: () => Navigator.pop(context),
          ),
          Text(
            "$title",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColor.darkText,
              fontSize: 26,
            ),
          ),
        ],
      ),
    );
  }

  Widget _body() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        primary: false,
        shrinkWrap: true,
        itemCount: content.length,
        itemBuilder: (BuildContext context, int index) {
          String d =
              "\u2022 ${content[index]!.body?.replaceAll("\n", "\n\u2022 ") ?? null}";
          return Consumer<ProfileSettingController>(
            builder: (context, profileController, child) {
              CustomerProfile _profile = profileController.profile;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AutoSizeText(
                    "${content[index]!.header}",
                    style: TextStyle(
                      color: Colors.black54,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  SizedBox(height: 10),
                  AutoSizeText(
                    "$d",
                    style: TextStyle(color: Colors.black54, fontSize: 14),
                    textAlign: TextAlign.left,
                  ),
                  ("${content[index]!.path}".isEmpty ||
                          content[index]!.path == null)
                      ? SizedBox()
                      : Padding(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          child: ElevatedButton(
                            onPressed: () {
                              switch (content[index]!.path) {
                                case '/currentsubscription':
                                  Get.to(() => GlobalNavBar(index: 2));
                                  break;
                                case '/vacation':
                                  Get.to(
                                    () => VacationScreen(
                                      vacationfrom:
                                          _profile.profile!.vacationfrom!,
                                      vacationto: _profile.profile!.vacationto!,
                                    ),
                                  );
                                  break;
                                case '/recentorders':
                                  Get.to(() => RecentSubscription());
                                  break;
                                case '/profile':
                                  Get.to(() => GlobalNavBar(index: 3));
                                  break;
                                case '/offer':
                                  Get.to(() => OffersScreen(doj: ""));
                                  break;
                                case '/recentorder':
                                  Get.to(() => RecentSubscription());
                                  break;
                                case '/wallet':
                                  Get.to(
                                    () => CFWalletScreen(
                                      customerProfile: CustomerProfile(),
                                    ),
                                  );
                                  break;
                                case '/address':
                                  Get.to(() => AddressPage());
                                  break;
                                case '/referral':
                                  Get.to(
                                    () => ReferralScreen(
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
                                    ),
                                  );
                                  break;
                                case '/help':
                                  Get.to(
                                    () => HelpScreen(
                                      username: "",
                                      email: "",
                                      cno: "",
                                    ),
                                  );
                                  break;
                                case '/productlist':
                                  Get.offAll(() => GlobalNavBar(index: 1));
                                  break;
                                default:
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(80, 40),
                              backgroundColor: AppColor.primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "${content[index]!.button}",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                  SizedBox(width: 20),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
