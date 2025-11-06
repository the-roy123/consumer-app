import 'package:cached_network_image/cached_network_image.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/providers/region.provider.dart';
import 'package:dailymoo/src/core/services/Http.service.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/features/phoneauth/ui/phoneauth.dart';
import 'package:dailymoo/src/presentation/features/selectcity/controller/selectcity.dart';
import 'package:dailymoo/src/presentation/shared/appnavigator.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';

class BuildCityCard extends StatelessWidget {
  final String cityName;
  final String cityId;
  final int index;
  final SelectCityController controller;
  final bool isQuickLogin;
  final String? path;
  const BuildCityCard({
    super.key,
    required this.cityName,
    required this.cityId,
    required this.index,
    required this.controller,
    required this.isQuickLogin,
    required this.path,
  });

  @override
  Widget build(BuildContext context) {
    final regionProvider = context.read<RegionProvider>();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          key: ValueKey(cityId),
          onTap: () async {
            print('####################clicked');
            // String currentRegion = regionProvider.currentRegionName;
            if (cityName.contains("Soon")) {
              controller.showToast("Coming soon in your area");
              return;
            } else {
              Map<String, dynamic> permission = {"active": true};
              final http = HttpService();
              try {
                permission = await http.getPermission();
              } catch (_) {}
              if ((permission['active_region_name'] ?? '').isNotEmpty) {
                if (permission['active_region_name'].toLowerCase() !=
                    cityName.toLowerCase()) {
                  controller.showToast(
                    "Your account is currently set to the ${permission['active_region_name']} region. Please switch your city to continue browsing or placing orders",
                    duration: 5,
                  );
                  return;
                }
              }
              // try {
              //   _permissions = await http.getPermission();
              //   setState(() {
              //     permissions = _permissions;
              //   });
              //   print('Testttt#################${permissions}');
              // } catch (_) {}

              // Only block if user is logged in, has vpa, and is trying to select the same city
              // if (accessToken!.isNotEmpty &&
              //     appProvider.vpa != null &&
              //     appProvider.vpa!.isNotEmpty &&
              //     currentRegion != cityName) {
              //   controller.showToast(
              //       "You can not change your city you are mapped with ${currentRegion}.");
              //   return;
              // }
              showDialog(
                context: context,
                barrierDismissible: false,
                barrierColor: Colors.black.withAlpha(25),
                builder: (_) => PopScope(
                  child: Center(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 32,
                            height: 32,
                            child: CircularProgressIndicator(
                              strokeWidth: 3,
                              color: AppColor.primaryColor,
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            "Loading...",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColor.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );

              await regionProvider.setRegionName(cityName);
              print('%%%%%%Set region name=${cityName}');
              Navigator.of(context).pop();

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
            }
          },
          child: Container(
            height: context.percentHeight * 14,
            width: context.percentWidth * 28,
            decoration: BoxDecoration(
              border: Border.all(color: AppColor.primaryColor.withAlpha(2)),
              borderRadius: BorderRadius.all(Radius.circular(20)),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  offset: Offset(8.0, 8.0),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(20),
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
