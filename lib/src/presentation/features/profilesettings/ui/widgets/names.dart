import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/profileediting/ui/editing_screen.dart';
import 'package:dailymoo/src/presentation/features/profilesettings/controller/profilesetting.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Names extends StatelessWidget {
  final ProfileSettingController controller;
  final Function() loginNav;
  const Names({required this.controller, required this.loginNav});

  void _navToEditProfile(BuildContext context) {
    if (controller.accessToken.isEmpty) {
      loginNav();
    } else {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => EditingScreen(
            customerProfile: controller.profile.profile!,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 20,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: 4,
        ),
        margin: EdgeInsets.zero,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColor.primaryColor,
              AppColor.testColor,
            ],
          ),
          borderRadius: new BorderRadius.circular(
            10,
          ),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: Colors.grey.withOpacity(0.4),
              offset: Offset(6.0, 6.0),
              blurRadius: 6.0,
            ),
          ],
        ),
        child: ListTile(
          onTap: () => _navToEditProfile(context),
          leading: SvgPicture.asset(
            "assets/svg/others/user.svg",
            height: 20,
            width: 20,
          ),
          title: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AutoSizeText(
                    (controller.accessToken.isEmpty)
                        ? controller.tempAccessToken.isNotEmpty
                            ? "Hey!"
                            : "Hey!"
                        : "${controller.profile.profile?.name ?? ""}",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                  ),
                  AutoSizeText(
                    !(controller.accessToken.isNotEmpty)
                        ? "Login / Register"
                        : "${controller.profile.profile?.cno ?? ""}",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                  ),
                ],
              ),
              Spacer(),
              (controller.accessToken.isNotEmpty)
                  ? GestureDetector(
                      onTap: () => _navToEditProfile(context),
                      child: SvgPicture.asset(
                        "assets/svg/others/edit.svg",
                        height: 25,
                        width: 25,
                      ),
                    )
                  : SizedBox(),
            ],
          ),
          // subtitle:
        ),
      ),
    );
  }
}
