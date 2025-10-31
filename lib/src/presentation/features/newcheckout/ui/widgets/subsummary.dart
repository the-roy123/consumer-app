import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/newcheckout/controller/newcheckout.dart';
import 'package:flutter/material.dart';

import 'rowsummary.dart';

class SubSummary extends StatelessWidget {
  final NewCheckoutController controller;
  final bool isModifying;
  final String endOn;
  final String startFrom;
  final Map<String, dynamic> subMap;
  final List<int> weekQuantity;
  const SubSummary({
    required this.controller,
    required this.isModifying,
    required this.endOn,
    required this.startFrom,
    required this.subMap,
    required this.weekQuantity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20,
        ),
        child: Card(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      (isModifying && endOn.isNotEmpty)
                          ? RowSummary(keyVal: "Ending on", value: endOn)
                          : SizedBox(),
                      !isModifying
                          ? RowSummary(keyVal: "Starting on", value: startFrom)
                          : SizedBox(),
                      !isModifying
                          ? endOn.isNotEmpty
                              ? RowSummary(keyVal: "Ending on", value: endOn)
                              : SizedBox()
                          : SizedBox(),
                      RowSummary(
                          keyVal: "Frequency",
                          value: controller.getFreq(subMap["frequency"])),
                      (subMap["frequency"] != "Customize")
                          ? RowSummary(
                              keyVal: "Quantity", value: subMap["quantity"])
                          : Center(),
                    ],
                  ),
                ),
                flex: 1,
              ),
              (subMap["frequency"] == "Customize")
                  ? Flexible(
                      flex: 1,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GridView.count(
                            crossAxisCount: controller.weekDays.length,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            children: List.generate(
                              controller.weekDays.length,
                              (index) => Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 10,
                                ),
                                child: Material(
                                  elevation: 4,
                                  color: (weekQuantity[index] != 0)
                                      ? AppColor.primaryColor
                                      : Colors.white,
                                  child: Center(
                                    child: Text(
                                      controller.weekDays[index],
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: (weekQuantity[index] != 0)
                                            ? Colors.white
                                            : AppColor.primaryColor,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          GridView.count(
                            shrinkWrap: true,
                            crossAxisCount: weekQuantity.length,
                            physics: NeverScrollableScrollPhysics(),
                            children: List.generate(
                              controller.weekDays.length,
                              (index) => Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 10,
                                ),
                                child: Material(
                                  color: Colors.white,
                                  child: Center(
                                    child: Text(
                                      weekQuantity[index].toString(),
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black54,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ))
                  : SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}
