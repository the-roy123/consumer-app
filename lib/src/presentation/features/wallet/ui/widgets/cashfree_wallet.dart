import 'package:dailymoo/src/presentation/features/wallet/ui/widgets/wallet_body.dart';
import 'package:dailymoo/src/presentation/shared/dm_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:dailymoo/src/infrastructure/models/customer_profile.dart';
import 'package:dailymoo/src/presentation/features/wallet/controller/cashfree_wallet.dart';

import 'package:dailymoo/src/presentation/shared/routeaware.dart';

class CFWalletScreen extends StatefulWidget {
  final CustomerProfile customerProfile;

  const CFWalletScreen({Key? key, required this.customerProfile})
      : super(key: key);
  @override
  _CFWalletScreenState createState() => _CFWalletScreenState();
}

class _CFWalletScreenState extends State<CFWalletScreen>
    with TickerProviderStateMixin, RouteAwareAnalytics {
  int balance = 0;

  @override
  AnalyticsRoute get route => AnalyticsRoute.wallet;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      context.read<CashFreeWalletController>().getWalletBalance();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CashFreeWalletController>(
      builder: (_, controller, __) => DMScaffold(
        child: Container(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Visibility(
                visible: controller.walletBalance.activeGateway!.isNotEmpty,
                child: WalletBody(
                  controller: controller,
                  customerProfile: widget.customerProfile,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
