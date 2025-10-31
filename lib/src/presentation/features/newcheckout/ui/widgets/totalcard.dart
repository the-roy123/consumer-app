import 'package:dough/dough.dart';
import 'package:flutter/material.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';

import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/presentation/features/newcheckout/controller/newcheckout.dart';

class TotalCard extends StatelessWidget {
  final String startFrom;
  // final RoundedLoadingButtonController buttonController;
  final NewCheckoutController controller;
  final bool isModifying;
  final Product product;
  final Map<String, dynamic> subMap;
  final Function warnDialog;
  final Function minOrderDialog;
  final Future<Widget?> Function(String, String) subDialog;
  const TotalCard({
    Key? key,
    required this.startFrom,
    // required this.buttonController,
    required this.controller,
    required this.isModifying,
    required this.product,
    required this.subMap,
    required this.warnDialog,
    required this.minOrderDialog,
    required this.subDialog,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
                        'Delivery starts from',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "$startFrom",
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
                      child: Text('Work')
                      // RoundedLoadingButton(
                      //   controller: buttonController,
                      //   valueColor: AppColor.primaryColor,
                      //   height: 45,
                      //   onPressed: () async {
                      //     var result =
                      //         await controller.onSmallButtonPressed(product);
                      //     if (result) {
                      //       isModifying
                      //           ? controller.modifySub(
                      //               context: context,
                      //               product: product,
                      //               subMap: subMap,
                      //               buttonController: buttonController,
                      //               warnDialog: warnDialog,
                      //               minOrderDialog: minOrderDialog,
                      //               startFrom: startFrom,
                      //               subDialog: subDialog,
                      //             )
                      //           : controller.placeSub(
                      //               startFrom: startFrom,
                      //               subMap: subMap,
                      //               subDialog: subDialog,
                      //               buttonController: buttonController,
                      //               warnDialog: warnDialog,
                      //               context: context,
                      //               minOrderDialog: minOrderDialog,
                      //               product: product,
                      //             );
                      //     } else {
                      //       buttonController.reset();
                      //     }
                      //   },
                      //   width: MediaQuery.of(context).size.width / 4,
                      //   color: Colors.white,
                      //   child: AutoSizeText(
                      //     "CONFIRM",
                      //     style: TextStyle(
                      //       color: AppColor.darkText,
                      //       fontSize: 14,
                      //     ),
                      //     maxLines: 1,
                      //   ),
                      // ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
