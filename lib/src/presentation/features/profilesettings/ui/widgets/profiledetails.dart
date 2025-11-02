import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/presentation/features/profilesettings/controller/profilesetting.dart';
import 'package:dailymoo/src/presentation/shared/fade_animation.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';

import 'cardtile.dart';
import 'names.dart';
import 'privacyterm.dart';
import 'settingbutton.dart';
import 'titeltext.dart';

class ProfileDetails extends StatelessWidget {
  final ProfileSettingController controller;
  final Function() loginNav;
  final Function()? logout;
  final RoundedLoadingButtonController buttonController;
  const ProfileDetails({
    required this.controller,
    required this.loginNav,
    required this.buttonController,
    required this.logout,
  });
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        TitelText(controller: controller),
        FadeAnimation(
          delay: 0.1,
          child: Names(
            controller: controller,
            loginNav: loginNav,
          ),
        ),
        20.heightBox,
        FadeAnimation(
          delay: 0.2,
          child: CardTile(
            loginNav: loginNav,
            controller: controller,
          ),
        ),
        20.heightBox,
        FadeAnimation(
          delay: 0.3,
          child: PrivacyTerm(),
        ),
        20.heightBox,
        (controller.accessToken.isEmpty)
            ? SizedBox()
            : FadeAnimation(
                delay: 0.4,
                child: SettingButtons(
                  controller: controller,
                  buttonController: buttonController,
                  logout: logout,
                ),
              ),
        20.heightBox,
        Text(
          'v' + AppConstants.getAppVersion(),
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColor.dotColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
