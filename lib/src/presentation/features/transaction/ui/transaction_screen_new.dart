import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/services/toast_services.dart';
import 'package:dailymoo/src/core/styles.dart';
import 'package:dailymoo/src/infrastructure/models/recent_transactions.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/features/transaction/controller/transactionlist.dart';
import 'package:dailymoo/src/presentation/features/transaction/ui/widgets/transaction_detail.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';

import 'widgets/titeltext.dart';

class NewTransactionScreen extends StatefulWidget {
  const NewTransactionScreen({Key? key}) : super(key: key);
  @override
  _NewTransactionScreenState createState() => _NewTransactionScreenState();
}

class _NewTransactionScreenState extends State<NewTransactionScreen>
    with TickerProviderStateMixin {
  var _botService = getIt<ToastService>();
  @override
  void initState() {
    super.initState();
    //CleverTapPlugin.recordScreenView("Transactions Screen");
    Future.delayed(Duration.zero, () {
      context.read<TransactionListController>().initValue();
      context.read<TransactionListController>().resetInitValue();
      context.read<TransactionListController>().getRecentTransaction();
    });
  }

  Future _orderDialog(BuildContext context, Transaction transaction) {
    return showModalBottomSheet<void>(
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(
            10,
          ),
          topRight: Radius.circular(
            10,
          ),
        ),
      ),
      context: context,
      builder: (BuildContext context) {
        return TransactionDetails(transaction: transaction);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    //ScreenUtil.init(context, width: 480, height: 1040, allowFontScaling: true);
    return Scaffold(
      body: Container(
        child: Container(
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/background_image.png"),
              fit: BoxFit.fill,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  20.heightBox,
                  TitelText(),
                  20.heightBox,
                  Text(
                    "Tap for transaction details",
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColor.darkText,
                    ),
                  ),
                  Consumer<TransactionListController>(
                    builder: (context, controller, child) => controller
                            .recentTransaction.transaction!.isNotEmpty
                        ? Expanded(
                            child: ListView(
                              children: [
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: controller
                                      .recentTransaction.transaction!.length,
                                  itemBuilder: (context, index) {
                                    var transaction = controller
                                        .recentTransaction.transaction![index];
                                    String reason = "";
                                    DateFormat formatter =
                                        DateFormat('EE dd MMMM yyyy');
                                    String formatted = formatter.format(
                                        DateTime.parse(transaction!.tdate!));
                                    String timeFormatted =
                                        transaction.ttime!.substring(0, 5);
                                    if (transaction.treason!.contains("PG")) {
                                      reason = "Via Payment Gateway";
                                    }
                                    if (transaction.treason!
                                        .contains("Scratch")) {
                                      reason = "Cashback from Scratch Card";
                                    } else
                                      reason = transaction.treason!;
                                    return ListTile(
                                        onTap: () {
                                          if (transaction.ttype ==
                                              Ttype.DEBIT) {
                                            if (transaction.products!.length >
                                                0) {
                                              _orderDialog(
                                                  context, transaction);
                                            } else {
                                              _botService.showToast(
                                                  message:
                                                      "No products available");
                                            }
                                          } else {
                                            _botService.showToast(
                                                message: "No transaction data");
                                          }
                                        },
                                        leading: Container(
                                          height: 30,
                                          width: 30,
                                          child:
                                              transaction.ttype == Ttype.DEBIT
                                                  ? Image.asset(
                                                      "assets/icons/minus.png")
                                                  : Image.asset(
                                                      "assets/icons/add.png"),
                                        ),
                                        contentPadding: EdgeInsets.symmetric(),
                                        title: AutoSizeText(
                                          "$reason",
                                          style: TextStyle(
                                            color: Colors.black54,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                          maxLines: 1,
                                        ),
                                        subtitle: AutoSizeText(
                                          "$timeFormatted, $formatted",
                                          style: TextStyle(
                                            color: Colors.grey,
                                          ),
                                          maxLines: 1,
                                        ),
                                        trailing: Container(
                                          height: 40,
                                          width: 80,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade100,
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(10)),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.currency_rupee,
                                                size: 16,
                                                color: AppColor.primaryColor,
                                              ),
                                              AutoSizeText(
                                                "${transaction.amount}",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColor.primaryColor,
                                                  fontSize: 15,
                                                ),
                                                maxLines: 1,
                                              ),
                                            ],
                                          ),
                                        ));
                                  },
                                ),
                                10.heightBox,
                                controller.isEmpty
                                    ? Center()
                                    : VxConditional(
                                        condition: controller.recentTransaction
                                                .transaction!.length >=
                                            10,
                                        builder: (context) => "Show more"
                                            .text
                                            .white
                                            .center
                                            .semiBold
                                            .make()
                                            .box
                                            .color(AppColor.primaryColor)
                                            .padding(EdgeInsets.only(
                                                top: 8,
                                                bottom: 8,
                                                left: 25,
                                                right: 25))
                                            .rounded
                                            .make()
                                            .onTap(() {
                                          controller.updateCounter();
                                        }),
                                      ),
                                10.heightBox,
                              ],
                            ),
                          )
                        : Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              150.heightBox,
                              Container(
                                // height: double.infinity,
                                width: double.infinity,
                                child: Center(
                                  child: Lottie.asset(
                                    "assets/lottie/no_transaction.json",
                                  ),
                                ),
                              ),
                              Text(
                                "No transactions",
                                textAlign: TextAlign.center,
                                style: AppTextStyle.body,
                              ),
                              SizedBox(
                                height: 20,
                              )
                            ],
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
