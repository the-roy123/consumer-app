import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/infrastructure/models/profile/wallet_balance.dart';
import 'package:dailymoo/src/presentation/features/addmoney/ui/add_money_screen.dart';
import 'package:dough/dough.dart';
import 'package:flutter/material.dart';

class BalanceCard extends StatelessWidget {
  const BalanceCard({
    Key? key,
    required this.wallet,
    required this.getTransactions,
  }) : super(key: key);
  final VoidCallback getTransactions;
  final WalletBalance wallet;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * .27,
      width: MediaQuery.of(context).size.width,
      margin: EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(20)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.grey.shade300,
            offset: Offset(5, 5),
            blurRadius: 10,
          )
        ],
      ),
      child: PressableDough(
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddMoneyScreen(
                  wallet: wallet,
                ),
              ),
            ).then((v) async => getTransactions());
          },
          child: ClipRRect(
            borderRadius: BorderRadius.all(
              Radius.circular(20),
            ),
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height * .27,
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Flexible(
                        child: Text(
                          'Total Balance',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                      Flexible(
                        flex: 2,
                        fit: FlexFit.tight,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Icon(
                              Icons.currency_rupee,
                              color: AppColor.darkText.withOpacity(0.8),
                              size: 30,
                            ),
                            Text(
                              wallet.balance!,
                              style: TextStyle(
                                fontSize: 31,
                                fontWeight: FontWeight.w700,
                                color: AppColor.darkText.withOpacity(0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Flexible(
                        child: Container(
                          width: MediaQuery.of(context).size.width / 2,
                          padding:
                              EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                          decoration: BoxDecoration(
                            color: AppColor.primaryColor,
                            borderRadius: BorderRadius.all(
                              Radius.circular(30),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 4.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 30,
                                ),
                                SizedBox(width: 5),
                                Flexible(
                                  child: AutoSizeText(
                                    "Add money",
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                    maxFontSize: 14,
                                    maxLines: 1,
                                    // overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  Positioned(
                    left: -180,
                    top: -180,
                    child: CircleAvatar(
                      radius: 130,
                      backgroundColor: AppColor.testColor,
                    ),
                  ),
                  Positioned(
                    left: -190,
                    top: -185,
                    child: CircleAvatar(
                      radius: 130,
                      backgroundColor: AppColor.primaryColor,
                    ),
                  ),
                  Positioned(
                    right: -185,
                    bottom: -180,
                    child: CircleAvatar(
                      radius: 130,
                      backgroundColor: AppColor.primaryColor,
                    ),
                  ),
                  Positioned(
                    right: -180,
                    bottom: -200,
                    child: CircleAvatar(
                      radius: 130,
                      backgroundColor: AppColor.testColor,
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
