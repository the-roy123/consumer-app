import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/profilesettings/controller/profilesetting.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:velocity_x/velocity_x.dart';

class SettingButtons extends StatelessWidget {
  final ProfileSettingController controller;
  // final RoundedLoadingButtonController buttonController;
  final Function()? logout;
  final ValueNotifier<bool> _isLoading = ValueNotifier<bool>(false);

  SettingButtons({
    required this.controller,
    // required this.buttonController,
    required this.logout,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: context.screenWidth / 3),
        child:
            // RoundedLoadingButton(
            //     controller: buttonController,
            //     height: 50,
            //     width: 80,
            //     borderRadius: 80,
            //     color: AppColor.primaryColor,
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.center,
            //       children: [
            //         SvgPicture.asset(
            //           "assets/svg/menu/logout.svg",
            //           height: 20,
            //           width: 20,
            //         ),
            //         Text(
            //           " Logout",
            //           style: TextStyle(
            //             color: Colors.white,
            //           ),
            //         )
            //       ],
            //     ),
            //     onPressed: () {
            //       showDialog(
            //         context: context,
            //         builder: (BuildContext context) {
            //           return AlertDialog(
            //             title: Text("Confirm Logout"),
            //             content: Text("Are you sure you want to logout?"),
            //             actions: <Widget>[
            //               TextButton(
            //                 onPressed: () => {
            //                   Navigator.of(context).pop(false),
            //                   buttonController.reset()
            //                 },
            //                 child: Text("Cancel"),
            //               ),
            //               TextButton(
            //                 onPressed: () {
            //                   // Perform logout action
            //                   logout?.call();
            //                   Navigator.of(context).pop(true);
            //                 },
            //                 child: Text("Logout"),
            //               ),
            //             ],
            //           );
            //         },
            //       );
            //     },
            //   ),

            ValueListenableBuilder<bool>(
          valueListenable: _isLoading,
          builder: (context, isLoading, _) {
            return SizedBox(
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColor,
                  // shape: RoundedRectangleBorder(
                  //   borderRadius: BorderRadius.circular(80),
                  // ),
                  disabledBackgroundColor: AppColor.primaryColor,
                  disabledForegroundColor: Colors.white,
                ),
                onPressed: isLoading
                    ? null
                    : () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: Text("Confirm Logout"),
                              content: Text("Are you sure you want to logout?"),
                              actions: <Widget>[
                                TextButton(
                                  onPressed: () => {
                                    Navigator.of(context).pop(false),
                                    _isLoading.value = false
                                  },
                                  child: Text("Cancel"),
                                ),
                                TextButton(
                                  onPressed: () {
                                    logout?.call();
                                    Navigator.of(context).pop(true);
                                  },
                                  child: Text("Logout"),
                                ),
                              ],
                            );
                          },
                        );
                      },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (!isLoading) ...[
                      SvgPicture.asset(
                        "assets/svg/menu/logout.svg",
                        height: 20,
                        width: 20,
                      ),
                      Text(
                        " Logout",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      )
                    ] else
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ));
  }
}
