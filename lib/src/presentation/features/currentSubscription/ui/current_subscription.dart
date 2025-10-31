import 'package:dailymoo/src/presentation/shared/globalnav/controller/globalnav.dart';
import 'package:dailymoo/src/presentation/shared/routeaware.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/presentation/features/currentSubscription/controller/currentsubscription.dart';

import 'widgets/newuser.dart';
import 'widgets/olduser.dart';

class CurrentSubscription extends StatefulWidget {
  @override
  _CurrentSubscriptionState createState() => _CurrentSubscriptionState();
}

class _CurrentSubscriptionState extends State<CurrentSubscription>
    with RouteAwareAnalytics {
  @override
  void initState() {
    super.initState();
    //CleverTapPlugin.recordScreenView("Current Subscription Screen");
    Future.delayed(Duration.zero, () {
      context.read<CurrentSubscriptionController>().getCurrentOrders();
    });
  }

  Future<bool> onWillPop(didPop) async {
    if (didPop) {
      return true;
    }
    context.read<GlobalNavController>().onTabSelected(0);
    return false;
  }

  @override
  AnalyticsRoute get route => AnalyticsRoute.currentsubscription;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvoked: onWillPop,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 20,
            ),
            child: Consumer<CurrentSubscriptionController>(
              builder: (context, controller, child) {
                return controller.appState == AppState.Busy
                    ? Container()
                    : (controller.currOrders.subscription == null ||
                            controller.currOrders.subscription!.isEmpty)
                        ? NewUser(controller: controller)
                        : OldUser(controller: controller);
              },
            ),
          ),
        ),
      ),
    );
  }
}
