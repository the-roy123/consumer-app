import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/services/branch_service.dart';
import 'package:dailymoo/src/presentation/features/currentSubscription/ui/current_subscription.dart';
import 'package:dailymoo/src/presentation/features/home/ui/home.dart';
import 'package:dailymoo/src/presentation/features/productlist/ui/product_list.dart';
import 'package:dailymoo/src/presentation/features/profilesettings/ui/profilesetting.dart';
// import 'package:clevertap_plugin/clevertap_plugin.dart';
import 'package:dailymoo/src/presentation/shared/appnavigator.dart';
import 'package:dailymoo/src/presentation/shared/ff_navigation.dart/nav_bar.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/controller/globalnav.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/widgets/exit_toast.dart';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class GlobalNavBar extends StatefulWidget {
  final selectedLocation;
  final int? index;
  final int? cIndex;
  final String? catName;

  const GlobalNavBar({
    Key? key,
    this.selectedLocation,
    this.index,
    this.cIndex,
    this.catName,
  }) : super(key: key);

  @override
  _GlobalNavBarState createState() => _GlobalNavBarState();
}

class _GlobalNavBarState extends State<GlobalNavBar>
    with WidgetsBindingObserver {
  Map<String, dynamic> version = {};
  // late CleverTapPlugin _clevertapPlugin;

  String catName = "";

  GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey();

  void pushClickedPayloadReceived(Map<String, dynamic> map) {
    try {
      print("pushClickedPayloadReceived called");
      var route = map["route"] == null ? "" : map["route"];
      var category = map["category"] == null ? "" : map["category"];
      Get.to(() => AppNavigator(url: route, args: category));
    } catch (e) {
      print(e);
    }
  }

  inAppNotificationDismissed(Map<String, dynamic> map) {
    print("inAppNotificationDismissed called");
    // AppNavigator(url: map["route"]);
  }

  inAppNotificationButtonClicked(Map<String, dynamic>? map) {
    print("inAppNotificationButtonClicked called = ${map.toString()}");
    var route = map!["route"] == null ? "" : map["route"];
    var category = map["category"] == null ? "" : map["category"];
    Get.to(() => AppNavigator(url: route, args: category));
  }

  void inboxNotificationButtonClicked(Map<String, dynamic> map) {
    print("inboxNotificationButtonClicked called = ${map.toString()}");
  }

  void profileDidInitialize() {
    print("profileDidInitialize called");
  }

  void profileDidUpdate(Map<String, dynamic>? map) {
    print("profileDidUpdate called");
  }

  void pushAmpPayloadReceived(Map<String, dynamic> map) {
    print("pushAmpPayloadReceived called");
    var data = jsonEncode(map);
    print("Push Amp Payload = " + data.toString());
    // CleverTapPlugin.createNotification(data);
  }

  void showSnack(String text) {
    if (_scaffoldKey.currentContext != null) {
      context.read<GlobalNavController>().showToast(text);
    }
  }

  @override
  void initState() {
    super.initState();
    catName = widget.catName ?? "";
    WidgetsBinding.instance.addObserver(this);
    if (Platform.isAndroid) {
      FirebaseMessaging.onMessageOpenedApp.listen((event) {
        print("pushdata ${event.data}");
      });
    }
    Future.delayed(Duration.zero, () {
      context.read<GlobalNavController>().updateInd(widget.cIndex ?? 0);
      context.read<GlobalNavController>().onTabSelected(widget.index ?? 0);
    });
    Future.delayed(const Duration(milliseconds: 200), () {
      BranchServices().initAppLink();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      Future.delayed(const Duration(milliseconds: 200), () {
        //BranchServices().initAppLink();
        //activateCleverTapFlutterPluginHandlers();
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  DateTime currentBackPressTime = DateTime(0);
  String exitWarning = "Press back again to close the app";

  Widget tapBody(GlobalNavController controller) {
    return Center(
      child: [
        HomeScreen(selectedLocation: widget.selectedLocation),
        ProductsList(index: controller.ind, catName: catName),
        CurrentSubscription(),
        ProfileSettings(),
      ].elementAt(controller.selectedIndex),
    );
  }

  // ignore: missing_return
  Future<bool> onWillPop() async {
    DateTime now = DateTime.now();
    if (context.read<GlobalNavController>().selectedIndex == 0) {
      if (currentBackPressTime.year == 0 ||
          now.difference(currentBackPressTime) > Duration(seconds: 1)) {
        currentBackPressTime = now;
        context.read<GlobalNavController>().showToast(exit_warning);
        return Future.value(false);
      }
      return Future.value(true);
    } else {
      context.read<GlobalNavController>().onTabSelected(0);
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onWillPop,
      child: Consumer<GlobalNavController>(
        builder: (context, controller, child) => Scaffold(
          body: Container(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/background_image.png"),
                  fit: BoxFit.fill,
                ),
              ),
              child: tapBody(controller),
            ),
          ),
          bottomNavigationBar: FFNavigationBar(
            theme: FFNavigationBarTheme(
              selectedItemBorderColor: Colors.transparent,
              selectedItemBackgroundColor: AppColor.primaryColor,
              selectedItemIconColor: Colors.white,
              selectedItemLabelColor: AppColor.primaryColor,
              selectedItemTextStyle: TextStyle(fontSize: 9),
              unselectedItemTextStyle: TextStyle(fontSize: 9),
            ),
            selectedIndex: controller.selectedIndex,
            onSelectTab: (index) {
              controller.onTabSelected(index);
              controller.updateInd(0);
            },
            items: [
              FFNavigationBarItem(
                iconData: (controller.selectedIndex == 0)
                    ? Icons.home_filled
                    : Icons.home_outlined,
                label: 'Home',
              ),
              FFNavigationBarItem(
                iconData: (controller.selectedIndex == 1)
                    ? Icons.shopping_cart_rounded
                    : Icons.shopping_cart_outlined,
                label: 'Products',
              ),
              FFNavigationBarItem(
                iconData: (controller.selectedIndex == 2)
                    ? Icons.shopping_basket_rounded
                    : Icons.shopping_basket_outlined,
                label: 'Subscriptions',
              ),
              FFNavigationBarItem(
                iconData: (controller.selectedIndex == 3)
                    ? Icons.menu
                    : Icons.menu_outlined,
                label: 'Menu',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
