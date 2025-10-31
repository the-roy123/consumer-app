import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/presentation/features/profilesettings/controller/profilesetting.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/material.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';

import 'cardtile.dart';
import 'names.dart';
import 'privacyterm.dart';
import 'settingbutton.dart';

class NoUserDetails extends StatelessWidget {
  final ProfileSettingController controller;
  final Function() loginNav;
  // final RoundedLoadingButtonController buttonController;
  final Function()? logout;
  const NoUserDetails({
    required this.controller,
    required this.loginNav,
    // required this.buttonController,
    required this.logout,
  });
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: PageHeader(
            shouldPop: false,
            subHeader: 'my',
            header: 'Profile',
          ),
        ),
        Names(
          controller: controller,
          loginNav: loginNav,
        ),
        SizedBox(
          height: 20,
        ),
        CardTile(
          controller: controller,
          loginNav: loginNav,
        ),
        SizedBox(
          height: 20,
        ),
        PrivacyTerm(),
        SizedBox(
          height: 20,
        ),
        (controller.tempAccessToken.isNotEmpty &&
                controller.accessToken.isEmpty)
            ? SettingButtons(
                controller: controller,
                // buttonController: buttonController,
                logout: logout,
              )
            : SizedBox(),
        SizedBox(
          height: 20,
        ),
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
