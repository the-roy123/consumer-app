import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/presentation/features/phoneauth/ui/phoneauth.dart';
import 'package:dailymoo/src/presentation/features/selectcity/controller/selectcity.dart';
import 'package:dailymoo/src/presentation/shared/appnavigator.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';

class BuildCityCard extends StatelessWidget {
  final String cityName;
  final String cityId;
  final int index;
  final SelectCityController controller;
  final bool isQuickLogin;
  final String? path;
  const BuildCityCard({
    required this.cityName,
    required this.cityId,
    required this.index,
    required this.controller,
    required this.isQuickLogin,
    required this.path,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () async {
            if (cityName.contains("Soon")) {
              controller.showToast("Coming soon in your area");
            } else {
              await controller.setAddress(cityName,cityId).then((_) {
                if (isQuickLogin) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => PhoneAuthScreen(
                        path: "/dashboard",
                        args: {"subLocality": cityName},
                      ),
                    ),
                  );
                } else {
                  if (path != null) {
                    AppNavigator(url: path!);
                  } else {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => GlobalNavBar(index: 0),
                      ),
                      (route) => false,
                    );
                  }
                }
              });
            }
          },
          child: Container(
            height: context.percentHeight * 14, //screen util replace
            width: context.percentWidth * 28, //screen util replace
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColor.primaryColor.withOpacity(0.2),
              ),
              borderRadius: BorderRadius.all(
                Radius.circular(20), //screen util replace
              ),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  offset: new Offset(8.0, 8.0),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(20), //screen util replace
                child: CachedNetworkImage(
                  imageUrl:
                      "${ApiService.ASSETS_API}regions/${cityName.toLowerCase()}.png",
                  placeholder: (context, url) =>
                      Image.asset("assets/icons/placeholder.png"),
                  errorWidget: (context, url, error) => Icon(Icons.error),
                ),
              ),
            ),
          ),
        ),
        8.heightBox,
        cityName.text.center.color(Colors.grey).ellipsis.size(13).make(),
      ],
    );
  }
}
