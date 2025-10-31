import 'package:dailymoo/src/infrastructure/models/customer_profile.dart';
import 'package:dailymoo/src/infrastructure/models/profile/wallet_balance.dart';
import 'package:dailymoo/src/presentation/features/wallet/controller/cashfree_wallet.dart';
import 'package:dailymoo/src/presentation/features/wallet/ui/widgets/balance_card.dart';
import 'package:dailymoo/src/presentation/features/wallet/ui/widgets/wallet_option.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:velocity_x/velocity_x.dart';

class WalletBody extends StatelessWidget {
  WalletBody({
    Key? key,
    this.wallet,
    required this.customerProfile,
    required this.controller,
  }) : super(key: key);

  final WalletBalance? wallet;
  final CustomerProfile customerProfile;
  final CashFreeWalletController controller;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<OverscrollIndicatorNotification>(
      onNotification: (overscroll) {
        overscroll.disallowIndicator();
        return true;
      },
      child: ListView(
        children: [
          const PageHeader(
            shouldPop: true,
            subHeader: 'my',
            header: 'Wallet',
          ),
          10.heightBox,
          BalanceCard(
            wallet: controller.walletBalance,
            getTransactions: () async {
              controller.getWalletBalance();
            },
          ),
          10.heightBox,
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  WalletOption(
                    icon: "transaction",
                    text: "Transactions",
                    push: "/transactions",
                  ),
                  10.widthBox,
                  WalletOption(
                    icon: "offers",
                    text: "Offers",
                    push: "/offer",
                    args: {"doj": controller.walletBalance.doj},
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  WalletOption(
                    icon: "help",
                    text: "FAQs",
                    push: "/help",
                    profile: customerProfile.profile,
                  ),
                  10.widthBox,
                  WalletOption(
                    icon: "refer",
                    text: "Refer",
                    push: "/referral",
                    profile: customerProfile.profile,
                  ),
                ],
              ),
            ],
          ),
          10.heightBox,
          10.heightBox,
          SvgPicture.asset(
            "assets/svg/others/wallet-ill.svg",
            height: 160,
            width: 160,
          ),
        ],
      ),
    );
  }
}
