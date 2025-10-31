import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/subscription/controller/subscription.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:velocity_x/velocity_x.dart';

class SubScriptionPicker extends StatelessWidget {
  final SubscriptionController controller;
  final Function selectdate;
  const SubScriptionPicker({
    Key? key,
    required this.controller,
    required this.selectdate(BuildContext context, bool isStart),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    DateFormat yearMM = DateFormat('MMM yyyy');
    DateFormat day = DateFormat('EEEE');
    return Container(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          (controller.selectedChoice == "One Day")
                              ? "Get on"
                              : "Start From ",
                          style: TextStyle(
                            color: Colors.black54,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 10,
                          ),
                          child: GestureDetector(
                            onTap: () {
                              selectdate(context, true);
                            },
                            child: Container(
                              width: context.screenWidth / 3,
                              height: 60,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5.0),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: 10,
                                  horizontal: 10,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    AutoSizeText(
                                      "${controller.startDate.day} ",
                                      style: TextStyle(
                                        color: AppColor.primaryColor,
                                        fontSize: 24,
                                      ),
                                      // maxFontSize: 30,
                                      minFontSize: 24,
                                    ),
                                    Flexible(
                                      child: AutoSizeText.rich(
                                        TextSpan(
                                          text:
                                              "${yearMM.format(controller.startDate)}\n",
                                          children: [
                                            TextSpan(
                                              text:
                                                  "${day.format(controller.startDate)}",
                                              style: TextStyle(
                                                color: AppColor.darkText,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                        softWrap: true,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.left,
                                        style: TextStyle(
                                          color: AppColor.darkText,
                                          fontSize: 12,
                                        ),
                                        minFontSize: 12,
                                        maxLines: 2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  20.widthBox,
                  (controller.selectedChoice == "One Day")
                      ? Center()
                      : Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "End On (Optional)",
                                style: TextStyle(
                                  color: Colors.black54,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                child: GestureDetector(
                                  onTap: () {
                                    selectdate(context, false);
                                  },
                                  child: Container(
                                    width: context.screenWidth / 3,
                                    height: 60,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey),
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(5.0),
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 10,
                                        horizontal: 10,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          AutoSizeText(
                                            (controller.endDate.year != 0)
                                                ? "${controller.endDate.day} "
                                                : "Select Date",
                                            style: TextStyle(
                                              color: AppColor.primaryColor,
                                              fontSize:
                                                  (controller.endDate.year != 0)
                                                      ? 24
                                                      : 14,
                                            ),
                                            // maxFontSize: 30,
                                            minFontSize: 12,
                                          ),
                                          Flexible(
                                            child: AutoSizeText.rich(
                                              TextSpan(
                                                text: (controller
                                                            .endDate.year !=
                                                        0)
                                                    ? "${yearMM.format(controller.endDate)}\n"
                                                    : "",
                                                children: [
                                                  TextSpan(
                                                    text: (controller
                                                                .endDate.year !=
                                                            0)
                                                        ? "${day.format(controller.endDate)}"
                                                        : "",
                                                    style: TextStyle(
                                                      color: AppColor.darkText,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              softWrap: true,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.left,
                                              style: TextStyle(
                                                color: AppColor.darkText,
                                                fontSize: 12,
                                              ),
                                              minFontSize: 12,
                                              maxLines: 2,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                  (controller.selectedChoice == "One Day" ||
                          controller.endDate.year == 0)
                      ? SizedBox()
                      : Container(
                          margin: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height *
                                  0.03), // Adjust the top margin as needed
                          child: IconButton(
                            icon: Icon(
                              Icons.delete,
                              color: AppColor.primaryColor,
                              size: 30,
                            ),
                            onPressed: () => controller.setEndDate(DateTime(0)),
                          ),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
