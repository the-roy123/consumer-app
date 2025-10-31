import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';

import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/settings/controller/settings.dart';

import 'package:dailymoo/src/presentation/shared/routeaware.dart';
import 'package:dailymoo/src/presentation/shared/web_view.dart';

class SettingScreen extends StatefulWidget {
  @override
  _SettingScreenState createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen>
    with RouteAwareAnalytics {
  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      context.read<SettingsController>().initValue();
      context.read<SettingsController>().getInfo();
    });
    super.initState();
  }

  @override
  AnalyticsRoute get route => AnalyticsRoute.settings;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/background_image.png"),
              fit: BoxFit.fill,
            ),
          ),
          child: Consumer<SettingsController>(
            builder: (context, controller, child) => ListView(
              children: [
                PageHeader(
                  shouldPop: true,
                  header: 'Legal',
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      20.heightBox,
                      _headers("Misc"),
                      20.heightBox,
                      _clickable("Privacy Policy", context, function: () {
                        return Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => CustomWebView(
                              url: "https://terms.dailymoo.in/privacy",
                              loading: "privacy",
                            ),
                          ),
                        );
                      }),
                      20.heightBox,
                      _clickable("Terms of Services", context, function: () {
                        return Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => CustomWebView(
                              url: "https://terms.dailymoo.in/terms",
                              loading: "terms",
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _clickable(String name, BuildContext context, {Function()? function}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: GestureDetector(
        onTap: function,
        child: Text(
          name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColor.darkText,
            fontSize: 18,
          ),
        ),
      ),
    );
  }

  Widget _headers(String name) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Text(
            name,
            style: TextStyle(
              color: AppColor.primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          SizedBox(
            width: 20,
          ),
          Expanded(
            child: Container(
              color: AppColor.primaryColor,
              height: 1,
              width: double.infinity,
            ),
          ),
        ],
      ),
    );
  }
}
