import 'dart:convert';

import 'package:clevertap_plugin/clevertap_plugin.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/presentation/features/auth/ui/auth_router.dart';
import 'package:dailymoo/src/presentation/features/home/controller/home.dart';
import 'package:dailymoo/src/presentation/features/home/ui/widgets/home_shimmer.dart';
import 'package:dailymoo/src/presentation/features/home/ui/widgets/weeklybutton.dart';
import 'package:dailymoo/src/presentation/shared/appnavigator.dart';
import 'package:dailymoo/src/presentation/shared/routeaware.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:velocity_x/velocity_x.dart';

import 'widgets/imagecarousel.dart';
import 'widgets/nosubscription.dart';
import 'widgets/titeltext.dart';

class HomeScreen extends StatefulWidget {
  final String? selectedLocation;

  const HomeScreen({Key? key, this.selectedLocation}) : super(key: key);
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with RouteAwareAnalytics, WidgetsBindingObserver {
  String _name = "";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    activateCleverTapFlutterPluginHandlers();

    CleverTapPlugin.setDebugLevel(3);
    CleverTapPlugin.createNotificationChannel(
        "dailymoo", "Daily Moo", "Daily Moo", 3, true);
    CleverTapPlugin.initializeInbox();
    CleverTapPlugin.registerForPush(); //only for iOS

    // FirebaseMessaging.onMessageOpenedApp.listen((event) {});
    Future.delayed(Duration.zero, () {
      context.read<HomeController>().initValue();
      context.read<HomeController>().callProducts();
      context.read<HomeController>().getOffers();
      // context.read<HomeController>().checkData();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      Future.delayed(
        const Duration(milliseconds: 1000),
        () {
          activateCleverTapFlutterPluginHandlers();
        },
      );
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  AnalyticsRoute get route => AnalyticsRoute.dashboard;

  late CleverTapPlugin _clevertapPlugin;

  Future<void>? activateCleverTapFlutterPluginHandlers() {
    _clevertapPlugin = new CleverTapPlugin();
    _clevertapPlugin
        .setCleverTapPushAmpPayloadReceivedHandler(pushAmpPayloadReceived);

    // ignore: todo
    // TODO not getting called on clickig notification

    _clevertapPlugin.setCleverTapPushClickedPayloadReceivedHandler(
        pushClickedPayloadReceived);
    _clevertapPlugin.setCleverTapInAppNotificationDismissedHandler(
        inAppNotificationDismissed);
    _clevertapPlugin
        .setCleverTapProfileDidInitializeHandler(profileDidInitialize);
    _clevertapPlugin.setCleverTapProfileSyncHandler(profileDidUpdate);
    _clevertapPlugin.setCleverTapInAppNotificationButtonClickedHandler(
        inAppNotificationButtonClicked);
    return null;
  }

  void pushClickedPayloadReceived(Map<String, dynamic> map) {
    try {
      print("pushClickedPayloadReceived called");
      var route = map["route"] ?? "";
      var category = map["category"] ?? "";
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
    var category = map["category"] ?? "";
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

  Future _loginModal() {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => KeyboardVisibilityProvider(
          child: AuthRouter(
            path: '/profile',
            args: "",
          ),
        ),
      ),
    ).then((value) {
      if (value != null) {
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Consumer<HomeController>(
          builder: (context, controller, child) {
            _name = controller.name;
            return controller.appState == AppState.Busy
                ? HomeShimmer()
                : RefreshIndicator(
                    onRefresh: () async {
                      await controller.reloadInitialData();
                    },
                    child: CustomScrollView(
                      physics: BouncingScrollPhysics(),
                      slivers: [
                        SliverAppBar(
                          automaticallyImplyLeading: false,
                          elevation: 0,
                          toolbarHeight: 80,
                          backgroundColor: Colors.transparent,
                          title: Center(
                            child: TitelText(
                              name: _name,
                              controller: controller,
                              loginModel: _loginModal,
                            ),
                          ),
                        ),
                        SliverList(
                          delegate: SliverChildListDelegate(
                            [
                              VxConditional(
                                condition: controller.offers.offers!.isEmpty,
                                fallback: (context) {
                                  return ImageCarousel(controller: controller);
                                },
                                builder: (context) {
                                  return Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: Shimmer.fromColors(
                                      direction: ShimmerDirection.ltr,
                                      baseColor: Colors.grey.shade100,
                                      highlightColor: Colors.grey.shade200,
                                      child: AspectRatio(
                                        aspectRatio: 2060 / 868,
                                        child: Container(
                                          height: 300,
                                          width: 600,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(10),
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.grey.shade200,
                                                //spreadRadius: ScreenUtil().setWidth(2),
                                                blurRadius: 6,
                                                offset: Offset(0,
                                                    6), // changes position of shadow
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              WeeklySubscriptionButton(
                                  loginModal: _loginModal,
                                  controller: controller),
                              NoSubScription(controller: controller),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
          },
        ),
      ),
    );
  }
}
