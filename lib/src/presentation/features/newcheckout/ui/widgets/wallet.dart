import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/addmoney/ui/add_money_screen.dart';
import 'package:dailymoo/src/presentation/features/newcheckout/controller/newcheckout.dart';
import 'package:flutter/material.dart';

class Wallet extends StatelessWidget {
  final NewCheckoutController controller;
  const Wallet({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 20,
      ),
      child: Card(
        child: ListTile(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddMoneyScreen(
                  wallet: controller.walletBalance,
                ),
              ),
            ).then((v) async {
              await controller.getWalletBalance();
              controller.reload();
            });
          },
          title: Row(
            children: [
              Flexible(
                child: Text(
                  "Wallet Balance",
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 16,
                  ),
                ),
              ),
              // Spacer(), // Optional, can be removed if you want a more compact layout
              Visibility(
                visible: !(MediaQuery.of(context).textScaleFactor > 1.0),
                child: Flexible(
                  child: Row(
                    children: [
                      Icon(
                        Icons.currency_rupee,
                        size: 18, // Adjust size as needed
                        color: AppColor.darkText,
                      ),
                      SizedBox(
                          width:
                              4), // Space between the rupee icon and balance amount
                      Text(
                        "${controller.balance}",
                        style: TextStyle(
                          color: AppColor.darkText,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          subtitle: Visibility(
            visible: MediaQuery.of(context).textScaleFactor > 1.0,
            child: Row(
              children: [
                Icon(
                  Icons.currency_rupee,
                  size: 18, // Adjust the size as needed
                  color: AppColor.darkText,
                ),
                SizedBox(
                    width:
                        4), // Space between the rupee icon and balance amount
                Text(
                  "${controller.balance}",
                  style: TextStyle(
                    color: AppColor.darkText,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          leading: Icon(
            Icons.account_balance_wallet,
            color: AppColor.primaryColor,
          ),
          trailing: CircleAvatar(
            backgroundColor: AppColor.primaryColor,
            maxRadius: 18,
            minRadius: 14,
            child: Icon(
              Icons.add,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
