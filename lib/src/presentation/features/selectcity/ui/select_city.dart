import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dailymoo/src/presentation/features/selectcity/controller/selectcity.dart';

import 'package:dailymoo/src/presentation/shared/routeaware.dart';
import 'widgets/body.dart';

class SelectCityScreen extends StatefulWidget {
  final bool isQuickLogin;
  final String? path;
  final Map? args;

  const SelectCityScreen(
      {Key? key, required this.isQuickLogin, this.path, this.args})
      : super(key: key);
  @override
  _SelectCityScreenState createState() => _SelectCityScreenState();
}

class _SelectCityScreenState extends State<SelectCityScreen>
    with RouteAwareAnalytics {
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  var connectionStatus;
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      // context.read<SelectCityController>().getLocation();
    });
  }

  @override
  AnalyticsRoute get route => AnalyticsRoute.selectcity;

  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      body: Container(
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/background_image.png"),
              fit: BoxFit.fill,
            ),
          ),
          child: Consumer<SelectCityController>(
            builder: (context, controller, child) => Body(
              controller: controller,
              isQuickLogin: widget.isQuickLogin,
              path: widget.path,
            ),
          ),
        ),
      ),
    );
  }
}
