import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/presentation/features/newcheckout/ui/new_checkout.dart';
import 'package:dailymoo/src/presentation/features/subscription/controller/subscription.dart';
import 'package:dough/dough.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:velocity_x/velocity_x.dart';

class TotalCard extends StatelessWidget {
  final SubscriptionController controller;
  final Product product;
  final double screenRatio;
  const TotalCard({
    Key? key,
    required this.controller,
    required this.product,
    required this.screenRatio,
  }) : super(key: key);

  Future<String?> showWarn(BuildContext context) {
    DateFormat eeeeDDMM = DateFormat('EEEE dd MMM');
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Color.fromARGB(255, 254, 254, 254),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              10,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                "assets/lottie/time.json",
                height: 150,
                width: 150,
                repeat: true,
              ),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: <TextSpan>[
                    TextSpan(
                      text: 'Your delivery starts from\n',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),
                    TextSpan(
                      text: '${eeeeDDMM.format(controller.startDate)}.',
                      style: TextStyle(
                        color: AppColor.darkText,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              20.heightBox,
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: <TextSpan>[
                    TextSpan(
                      text: 'Subscribe before ',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),
                    TextSpan(
                      text: '${controller.cutoffFormat} ',
                      style: TextStyle(
                        color: AppColor.darkText,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    TextSpan(
                      text: 'to get next day delivery.',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              20.heightBox,
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      style: TextButton.styleFrom(
                        minimumSize: Size(80, 40),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: BorderSide(
                            width: 1,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop("cancel");
                      },
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 16,
                  ),
                  Expanded(
                    child: TextButton(
                      style: TextButton.styleFrom(
                        minimumSize: Size(80, 40),
                        backgroundColor: AppColor.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop("proceed");
                      },
                      child: Text(
                        "Proceed",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  checkoutRoute(BuildContext context) {
    DateFormat formatter = DateFormat('EEE d MMM yyyy');
    var result = controller.checkZeroQuantity();
    if (result) {
      Get.to(
        () => NewCheckoutScreen(
          subMap: controller.queryParams,
          product: product,
          startFrom: formatter.format(controller.startDate),
          endOn: controller.endDate.year == 0
              ? ""
              : formatter.format(controller.endDate),
          weekQuantity: controller.weekQuantity,
          screenRatio: screenRatio,
          finalMap: controller.finalMap,
          cutoff: controller.cuttoff,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    DateFormat formatter = DateFormat('EEE d MMM yyyy');
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColor.primaryColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
            boxShadow: [
              BoxShadow(
                offset: Offset(0, -15),
                blurRadius: 20,
                color: Colors.grey.withOpacity(0.15),
              )
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Delivery starts from",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "${formatter.format(controller.startDate)}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 6,
                    ),
                    child: PressableDough(
                        child: ElevatedButton(
                      onPressed: () async {
                        var result = await controller.onPayPressed(product);
                        if (result) {
                          showWarn(context).then((value) {
                            if (value == "proceed") {
                              checkoutRoute(context);
                            }
                          });
                        } else {
                          if (controller.intervalDay == "nth" &&
                              controller.selectedChoice == "On Interval") {
                            return;
                          } else {
                            checkoutRoute(context);
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize:
                            Size(MediaQuery.of(context).size.width / 4, 40),
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: AutoSizeText(
                        "CONTINUE",
                        style: TextStyle(
                          color: AppColor.darkText,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                      ),
                    )),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
