import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/auth/ui/auth_router.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 80,
      ),
      child: ElevatedButton(
        onPressed: () async {
          Get.to(() => AuthRouter(path: '/currentsubscription', args: ""));
        },
        style: ElevatedButton.styleFrom(
          minimumSize: Size(100, 40),
          backgroundColor: AppColor.primaryColor,
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: AppColor.primaryColor,
              width: 1,
              style: BorderStyle.solid,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Text(
          "Login",
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
