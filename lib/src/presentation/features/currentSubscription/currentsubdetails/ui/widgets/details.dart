import 'dart:ui' as ui;

import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:velocity_x/velocity_x.dart';

import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/infrastructure/models/currentsubmodel.dart';
import 'package:dailymoo/src/presentation/features/currentSubscription/controller/currentsubscription.dart';

class Details extends StatelessWidget {
  final CurrentSubscriptionController controller;

  final Subscription subscription;
  const Details({
    required this.subscription,
    required this.controller,
  });
  @override
  Widget build(BuildContext context) {
    String date = DateFormat("EEE dd MMM yyyy").format(subscription.startdate!);
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          10,
        ),
      ),
      shadowColor: Colors.black38,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 10,
        ),
        child: Row(
          children: [
            Flexible(
              flex: 2,
              fit: FlexFit.tight,
              child: (controller.product.icon == null)
                  ? Image.asset("assets/icons/placeholder.png")
                  : CachedNetworkImage(
                      imageUrl:
                          "${ApiService.ASSETS_API}${controller.product.icon}",
                      placeholder: (context, url) =>
                          Image.asset("assets/icons/placeholder.png"),
                      imageBuilder: (context, imageProvider) => Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: imageProvider,
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                    ),
            ),
            SizedBox(
              width: 10,
            ),
            Expanded(
              flex: 6,
              child: Padding(
                padding: EdgeInsets.only(right: 10),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: AutoSizeText(
                        "${controller.product.name.isEmptyOrNull ? "" : controller.product.name}",
                        textDirection: ui.TextDirection.ltr,
                        style: TextStyle(
                          color: AppColor.darkText,
                          fontSize: 14,
                        ),
                        maxLines: 2,
                      ),
                    ),
                    10.heightBox,
                    Table(
                      columnWidths: const <int, TableColumnWidth>{
                        0: IntrinsicColumnWidth(),
                        1: FlexColumnWidth(),
                      },
                      children: [
                        TableRow(
                          children: [
                            Text(
                              "Start Date: ",
                              style: TextStyle(
                                color: AppColor.primaryColor,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              "$date",
                              style: TextStyle(
                                color: AppColor.primaryColor,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        TableRow(children: [
                          SizedBox(height: 5),
                          SizedBox(height: 5),
                        ]),
                        TableRow(
                          children: [
                            Text(
                              "Package: ",
                              style: TextStyle(
                                color: AppColor.primaryColor,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              "${controller.product.package}",
                              style: TextStyle(
                                color: AppColor.primaryColor,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
