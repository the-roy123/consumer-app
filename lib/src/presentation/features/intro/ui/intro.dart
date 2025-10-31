import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/services/branch_service.dart';
import 'package:dailymoo/src/presentation/features/intro/controller/intro.dart';
import 'package:dailymoo/src/presentation/features/intro/ui/widgets/buildimage.dart';
import 'package:dailymoo/src/presentation/features/selectcity/ui/select_city.dart';
import 'package:dailymoo/src/presentation/shared/app_components.dart';
import 'package:dailymoo/src/presentation/shared/routeaware.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:provider/provider.dart';

import 'widgets/buildbody.dart';
import 'widgets/buildtitel.dart';

class IntroScreen extends StatefulWidget {
  @override
  _IntroScreenState createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with WidgetsBindingObserver, RouteAwareAnalytics {
  final introKey = GlobalKey<IntroductionScreenState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    Future.delayed(Duration.zero, () {
      context.read<IntroController>().checkUserStatus();
      // AppEventHandler.sendEvent(
      //   eventName: "First Open",
      //   eventValue: {"date": DateTime.now().toIso8601String()},
      // );
    });
    Future.delayed(
      const Duration(milliseconds: 500),
      () {
        BranchServices().initAppLink();
      },
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      Future.delayed(
        const Duration(milliseconds: 1000),
        () {
          BranchServices().initAppLink();
        },
      );
    }
  }

  @override
  AnalyticsRoute get route => AnalyticsRoute.introscreen;

  Future<void> _onIntroEnd(BuildContext context) async {
    await IntroController().saveUsersNewVisit();
    // context.replaceRoute(SelectCityScreenRoute(isQuickLogin: false));
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (context) => SelectCityScreen(isQuickLogin: false),
      ),
      (route) => true,
    );
  }

  Future<void> _onQuickLogin(BuildContext context) async {
    await IntroController().saveUsersNewVisit();
    // context.router.popUntilRoot();
    // context.replaceRoute(SelectCityScreenRoute(isQuickLogin: true));
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (context) => SelectCityScreen(isQuickLogin: true),
      ),
      (route) => true,
    );
  }

  Future<bool> onWillPop() {
    DateTime currentBackPressTime = DateTime(0);
    DateTime now = DateTime.now();
    if (currentBackPressTime.year == 0 ||
        now.difference(currentBackPressTime) > Duration(seconds: 2)) {
      currentBackPressTime = now;
      AppComponents.showToast("Press back again to close the app");
      return Future.value(false);
    }
    return Future.value(true);
  }

  late double width;

  @override
  Widget build(BuildContext context) {
    // ScreenUtil.init(context, width: 480, height: 1040, allowFontScaling: false);

    var pageDecoration = PageDecoration(
      bodyPadding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
      imagePadding: EdgeInsets.zero,
    );

    return Scaffold(
      body: Consumer<IntroController>(
        builder: (ctx, controller, child) => Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/intro/intro_bg.png"),
              fit: BoxFit.fill,
            ),
          ),
          child: IntroductionScreen(
            globalBackgroundColor: Colors.transparent,
            key: introKey,
            pages: [
              PageViewModel(
                titleWidget: BuildTitel(titel: "Doorstep Delivery"),
                bodyWidget: BuildBody(
                    title:
                        "Milk, curd, paneer and much more... we will deliver to you in your city!"),
                image: BuildImage(assetName: 'illustration-1'),
                decoration: pageDecoration,
              ),
              PageViewModel(
                titleWidget: BuildTitel(titel: "Best Offers"),
                bodyWidget: BuildBody(
                    title: "Cashback, Bundle Product offers and many more..."),
                image: BuildImage(assetName: 'illustration-2'),
                decoration: pageDecoration,
              ),
              PageViewModel(
                titleWidget: BuildTitel(titel: "One Tap Customization"),
                bodyWidget: BuildBody(
                    title:
                        "For subscribing to your favourite product and pausing on vacation!"),
                image: BuildImage(assetName: 'illustration-3'),
                decoration: pageDecoration,
              ),
            ],
            onDone: () async => await _onIntroEnd(context),
            onSkip: () async => await _onQuickLogin(ctx),
            showSkipButton: true,
            skipOrBackFlex: 5,
            nextFlex: 5,
            dotsFlex: 3,
            skip: Center(
              child: AutoSizeText(
                'Quick Login',
                style: TextStyle(
                  color: AppColor.darkText,
                  fontSize: 16,
                ),
                maxLines: 1,
              ),
            ),
            next: Container(
              decoration: BoxDecoration(
                color: AppColor.primaryColor,
                borderRadius: BorderRadius.circular(
                  16,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 6,
                ),
                child: Center(
                  child: Text(
                    'Next',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            done: Container(
              decoration: BoxDecoration(
                color: AppColor.primaryColor,
                borderRadius: BorderRadius.circular(
                  16,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  //horizontal: 20,
                  vertical: 6,
                ),
                child: Center(
                  child: AutoSizeText(
                    'Get Started',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                  ),
                ),
              ),
            ),
            dotsDecorator: DotsDecorator(
              size: Size(10, 10),
              color: Colors.grey.shade400,
              activeColor: AppColor.primaryColor,
              activeSize: Size(22, 10),
              activeShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(25)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
