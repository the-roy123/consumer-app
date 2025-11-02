import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/infrastructure/models/customer_profile.dart';
import 'package:dailymoo/src/presentation/features/address/ui/address_screen.dart';
import 'package:dailymoo/src/presentation/features/help/ui/widegts/help_screen.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/views/address_page.dart';
import 'package:dailymoo/src/presentation/features/profileoffer/ui/offers_screen.dart';
import 'package:dailymoo/src/presentation/features/profilesettings/controller/profilesetting.dart';
import 'package:dailymoo/src/presentation/features/recentsubscription/ui/recent_subscription.dart';
import 'package:dailymoo/src/presentation/features/referral/ui/referral_screen.dart';
import 'package:dailymoo/src/presentation/features/settings/ui/settings_screen.dart';
import 'package:dailymoo/src/presentation/features/vacation/ui/vacations_screen.dart';
import 'package:dailymoo/src/presentation/features/wallet/ui/widgets/cashfree_wallet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class CardTile extends StatelessWidget {
  final ProfileSettingController controller;
  final Function() loginNav;
  const CardTile({required this.controller, required this.loginNav});

  _onTap(int index, BuildContext context) async {
    if (controller.accessToken.isNotEmpty) {
      if (index == 6) {
        Get.to(() => OffersScreen(doj: controller.profile.profile!.doj!));
      } else if (index == 0) {
        Get.to(() => CFWalletScreen(customerProfile: controller.profile));
      } else if (index == 2) {
        CustomerProfile _profile = controller.profile;
        Get.to(() => ReferralScreen(
              referral: _profile.profile!.refcode!,
              isRegistered: _profile.profile != null,
              refterm: _profile.profile!.refterms!,
              reftext: _profile.profile!.reftext!,
              refsend: _profile.profile!.refsend!,
              username: _profile.profile!.name!,
              redirecturl: _profile.profile!.redirecturl!,
              reflinkdesc: _profile.profile!.reflinkdesc!,
              reflinkicon: _profile.profile!.reflinkicon!,
              reflinktitle: _profile.profile!.reflinktitle!,
              reficon: _profile.profile!.reficon!,
            ));
      } else if (index == 4) {
        CustomerProfile _profile = controller.profile;
        Get.to(() => HelpScreen(
              email: _profile.profile!.email!,
              username: _profile.profile!.name!,
              cno: _profile.profile!.cno!,
            ));
      } else if (index == 3) {
        CustomerProfile _profile = controller.profile;
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => VacationScreen(
              vacationfrom: _profile.profile!.vacationfrom,
              vacationto: _profile.profile!.vacationto,
            ),
          ),
        ).then((vacation) {
          if (vacation != null) {
            Map<String, String> vac = vacation as Map<String, String>;
            controller.updateVacation(
              vac["vacationfrom"]!,
              vac["vacationto"]!,
            );
          }
        });
      } else if (index == 1) {
        Get.to(() => AddressPage());
      } else if (index == 5) {
        Get.to(() => SettingScreen());
      } else if (index == 7) {
        Get.to(() => RecentSubscription());
      }
    } else {
      if (index == 4) {
        Get.to(() => HelpScreen(username: "", email: "", cno: ""));
      } else {
        loginNav();
      }
    }
  }

  Widget _buildDivider() {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: 8,
      ),
      width: double.infinity,
      height: 1.0,
      color: Colors.grey.shade400,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      margin: EdgeInsets.fromLTRB(
        20,
        8,
        20,
        8,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          10,
        ),
      ),
      child: Column(
        children: [
          ListTile(
            leading: SvgPicture.asset(
              "assets/svg/menu/wallet.svg",
              height: 30,
              width: 30,
            ),
            title: Text(
              "Wallet",
              style: TextStyle(
                color: AppColor.darkText,
                fontSize: 14,
              ),
            ),
            trailing: Icon(Icons.keyboard_arrow_right),
            onTap: () {
              _onTap(0, context);
            },
            subtitle: AutoSizeText(
              "Add money & transactions",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
              ),
            ),
          ),
          _buildDivider(),
          ListTile(
            leading: SvgPicture.asset(
              "assets/svg/menu/offers.svg",
              height: 30,
              width: 30,
            ),
            title: Text(
              "Rewards",
              style: TextStyle(
                color: AppColor.darkText,
                fontSize: 14,
              ),
            ),
            trailing: Icon(Icons.keyboard_arrow_right),
            onTap: () {
              _onTap(6, context);
            },
            subtitle: AutoSizeText(
              "Scratchcards & offers",
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: TextStyle(
                fontSize: 12,
              ),
            ),
          ),
          _buildDivider(),
          ListTile(
            leading: SvgPicture.asset(
              "assets/svg/menu/address.svg",
              height: 30,
              width: 30,
            ),
            title: Text(
              "Address Book",
              style: TextStyle(
                color: AppColor.darkText,
                fontSize: 14,
              ),
            ),
            trailing: Icon(Icons.keyboard_arrow_right),
            onTap: () {
              _onTap(1, context);
            },
            subtitle: AutoSizeText(
              "Add & edit address",
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: TextStyle(
                fontSize: 12,
              ),
            ),
          ),
          _buildDivider(),
          ListTile(
            leading: SvgPicture.asset(
              "assets/svg/menu/refer.svg",
              height: 30,
              width: 30,
            ),
            title: Text(
              "Referral",
              style: TextStyle(
                color: AppColor.darkText,
                fontSize: 14,
              ),
            ),
            trailing: Icon(Icons.keyboard_arrow_right),
            onTap: () {
              _onTap(2, context);
            },
            subtitle: AutoSizeText(
              "Refer friends & earn",
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: TextStyle(
                fontSize: 12,
              ),
            ),
          ),
          _buildDivider(),
          (controller.profile.profile?.traceProduct ?? false == true)
              ? ListTile(
                  leading: Padding(
                    padding: const EdgeInsets.only(top: 6.0),
                    child: SvgPicture.asset(
                      "assets/svg/menu/trace.svg",
                      height: 20,
                      width: 20,
                    ),
                  ),
                  title: Text(
                    "Origin of your Milk",
                    style: TextStyle(
                      color: AppColor.darkText,
                      fontSize: 14,
                    ),
                  ),
                  trailing: Icon(Icons.keyboard_arrow_right),
                  onTap: () {
                    //FirebaseAnalytics().logEvent(name: "Trace_ProfileClick");
                    _onTap(8, context);
                  },
                  subtitle: AutoSizeText(
                    "Trace the origin of your product(milk)",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 12,
                    ),
                  ),
                )
              : SizedBox(),
          (controller.profile.profile?.traceProduct ?? false == true)
              ? _buildDivider()
              : SizedBox(),
          (controller.profile.profile?.viewVacation ?? 1) == 1
              ? ListTile(
                  leading: SvgPicture.asset(
                    "assets/svg/menu/vacation.svg",
                    height: 30,
                    width: 30,
                  ),
                  title: Text(
                    "Vacation",
                    style: TextStyle(
                      color: AppColor.darkText,
                      fontSize: 14,
                    ),
                  ),
                  trailing: Icon(Icons.keyboard_arrow_right),
                  onTap: () {
                    _onTap(3, context);
                  },
                  subtitle: AutoSizeText(
                    "Add vacation to hold subscription",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 12,
                    ),
                  ),
                )
              : SizedBox(),
          (controller.profile.profile?.viewVacation ?? 1) == 1
              ? _buildDivider()
              : SizedBox(),
          ListTile(
            leading: SvgPicture.asset(
              "assets/svg/menu/help.svg",
              height: 30,
              width: 30,
            ),
            title: Text(
              "Help & Support",
              style: TextStyle(
                color: AppColor.darkText,
                fontSize: 14,
              ),
            ),
            trailing: Icon(Icons.keyboard_arrow_right),
            onTap: () {
              _onTap(4, context);
            },
            subtitle: AutoSizeText(
              "Call or chat with us",
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: TextStyle(
                fontSize: 12,
              ),
            ),
          ),
          SizedBox(
            height: 6,
          )
        ],
      ),
    );
  }
}
