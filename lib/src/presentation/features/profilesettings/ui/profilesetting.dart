import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/app_events.dart';
import 'package:dailymoo/src/core/appeventhandler.dart';
import 'package:dailymoo/src/presentation/features/addmoney/controller/addmoney.dart';
import 'package:dailymoo/src/presentation/features/phoneauth/ui/phoneauth.dart';
import 'package:dailymoo/src/presentation/features/profilesettings/controller/profilesetting.dart';
import 'package:dailymoo/src/presentation/features/register/ui/register_screen.dart';
import 'package:dailymoo/src/presentation/features/selectcity/ui/select_city.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/controller/globalnav.dart';
import 'package:dailymoo/src/presentation/shared/routeaware.dart';
import 'package:flutter/material.dart';
import 'package:flutter_branch_sdk/flutter_branch_sdk.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';

import 'widgets/nouserdetails.dart';
import 'widgets/profiledetails.dart';

class ProfileSettings extends StatefulWidget {
  @override
  _ProfileSettingsState createState() => _ProfileSettingsState();
}

class _ProfileSettingsState extends State<ProfileSettings>
    with RouteAwareAnalytics {
  RoundedLoadingButtonController _buttonController =
      new RoundedLoadingButtonController();

  @override
  void initState() {
    super.initState();
    _razorpay = Razorpay();
    //CleverTapPlugin.recordScreenView("Profile Screen");
    Future.delayed(Duration.zero, () {
      context.read<ProfileSettingController>().initValue();
      context.read<ProfileSettingController>().getProfileData();
    });
  }

  Future<bool> onWillPop() async {
    context.read<GlobalNavController>().onTabSelected(0);
    return false;
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  @override
  AnalyticsRoute get route => AnalyticsRoute.profile;
  Future _loginModal(BuildContext context) async {
    var controller = context.read<ProfileSettingController>();
    await controller.getReferrealDetails();
    if (controller.tempAccessToken.isEmpty) {
      Get.to(() => PhoneAuthScreen(path: "/profile", args: ""));
    } else if (controller.accessToken.isEmpty &&
        controller.tempAccessToken.isNotEmpty) {
      return Get.to(
        () => RegisterScreen(
          path: '/profile',
          args: "",
          refname: controller.refname,
          refcode: controller.refcode,
        ),
      );
    }
  }

  late Razorpay _razorpay;
  logout() async {
    var controller = context.read<ProfileSettingController>();
    _buttonController.start();
    if (controller.accessToken.isNotEmpty ||
        controller.tempAccessToken.isNotEmpty) {
      var result = await controller.signOut();
      print('%%%%%%%%%%%%logout result=${result}');
      if (result) {
        AppEventHandler.sendEvent(eventName: AppEvents.LOGOUT);
        print('%%%%%%%%%%%%logout before branch sdk');
        FlutterBranchSdk.logout();
        print('%%%%%%%%%%%%logout before razor pay sdk');
        _razorpay.clear();
        print('%%%%%%%%%%%%logout before reset');
        context.read<AddMoneyController>().reset();
        print('%%%%%%%%%%%%logout after reset');
        // debugPrint('[Logout] AddMoneyController reset after logout');
        return Get.offAll(() => SelectCityScreen(isQuickLogin: false));
      } else {
        controller.showToast("Logout Failed");
      }
    } else {
      await controller.resetValues();
      _buttonController.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onWillPop,
      child: Container(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Consumer<ProfileSettingController>(
              builder: (context, controller, child) {
                return controller.appState == AppState.Busy
                    ? Container()
                    : controller.accessToken.isEmpty
                    ? NoUserDetails(
                        controller: controller,
                        loginNav: () => _loginModal(context),
                        buttonController: _buttonController,
                        logout: logout,
                      )
                    : ProfileDetails(
                        controller: controller,
                        loginNav: () => _loginModal(context),
                        buttonController: _buttonController,
                        logout: logout,
                      );
              },
            ),
          ),
        ),
      ),
    );
  }
}
