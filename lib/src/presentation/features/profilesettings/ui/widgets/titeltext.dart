import 'package:dailymoo/src/core/styles.dart';
import 'package:dailymoo/src/presentation/features/auth/ui/auth_router.dart';
import 'package:dailymoo/src/presentation/features/notification/ui/notification_screen.dart';
import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import 'package:dailymoo/src/presentation/features/profilesettings/controller/profilesetting.dart';

class TitelText extends StatelessWidget {
  final ProfileSettingController controller;
  const TitelText({required this.controller});
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 20,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "my",
                  style: AppTextStyle.smallHeader,
                ),
                Text(
                  "Profile",
                  style: AppTextStyle.bigHeader,
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MaterialButton(
                  color: Colors.white,
                  elevation: 4,
                  shape: CircleBorder(),
                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: SvgPicture.asset(
                      "assets/svg/others/notification-active.svg",
                      height: 25,
                      width: 25,
                    ),
                  ),
                  onPressed: () {
                    if (controller.accessToken.isNotEmpty) {
                      Get.to(() => NotificationScreen());
                    } else {
                      Get.to(
                        () => AuthRouter(
                          path: '/profile',
                          args: "",
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
