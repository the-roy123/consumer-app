import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/subscription/controller/subscription.dart';

import 'quantitypicker.dart';

class SmallPicker extends StatelessWidget {
  final SubscriptionController controller;
  final GlobalKey keyButton2;
  final GlobalKey keyButton3;
  const SmallPicker({
    Key? key,
    required this.controller,
    required this.keyButton2,
    required this.keyButton3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      padding: EdgeInsets.symmetric(horizontal: 10),
      duration: Duration(milliseconds: 200),
      child: ListView(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 10,
            ),
            child: AutoSizeText(
              "Select days you want your products to be delivered",
              style: TextStyle(
                color: Colors.black54,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
              maxLines: 2,
              textAlign: TextAlign.left,
            ),
          ),
          GridView.count(
            crossAxisCount: controller.weekDays.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: List.generate(
              controller.weekDays.length,
              (index) => Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 4,
                  vertical: 4,
                ),
                child: MaterialButton(
                  key: (index == 2) ? keyButton2 : null,
                  onPressed: () {
                    controller.onKeyButton2Pressed(index);
                  },
                  color: (controller.weekQuantity[index] < 1)
                      ? Colors.white
                      : (controller.isWeekDaySelected[index] &&
                              controller.index == index)
                          ? AppColor.primaryColor
                          : AppColor.secondaryColor,
                  child: Text(
                    controller.weekDays[index],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: (controller.weekQuantity[index] < 1)
                          ? AppColor.primaryColor
                          : (controller.isWeekDaySelected[index] &&
                                  controller.index == index)
                              ? Colors.white
                              : AppColor.darkText,
                    ),
                  ),
                  minWidth: controller.isWeekDaySelected[index] ? 50 : 30,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ),
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: controller.weekQuantity.length,
            physics: NeverScrollableScrollPhysics(),
            children: List.generate(
              controller.weekDays.length,
              (index) => Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                child: Center(
                  child: Text(
                    (controller.isWeekDaySelected[index])
                        ? controller.weekQuantity[index].toString()
                        : "0",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Visibility(
            visible: controller.index != -1,
            child: QuantityPicker(
              controller: controller,
              keyButton3: keyButton3,
            ),
          ),
        ],
      ),
    );
  }
}
