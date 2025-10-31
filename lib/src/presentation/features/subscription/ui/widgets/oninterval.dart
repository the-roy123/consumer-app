import 'package:dailymoo/src/core/app_color.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

import 'package:dailymoo/src/presentation/features/subscription/controller/subscription.dart';

import 'quantitypicker.dart';

class OnInterval extends StatelessWidget {
  final SubscriptionController controller;
  final GlobalKey<FormState> formKey;
  final GlobalKey keyButton3;
  const OnInterval({
    Key? key,
    required this.controller,
    required this.formKey,
    required this.keyButton3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          20.heightBox,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Every",
                style: TextStyle(
                  color: AppColor.darkText,
                  fontSize: 16,
                ),
              ),
              20.widthBox,
              Form(
                key: formKey,
                child: SizedBox(
                  height: 60,
                  width: 100,
                  child: Center(
                    child: DropdownButton<String>(
                      elevation: 0,
                      value: controller.intervalDay,
                      hint: Text(
                        "nth",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      items: <String>[
                        'nth',
                        '2nd',
                        '3rd',
                        '4th',
                        '5th',
                        '6th',
                        '7th'
                      ].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(
                            value,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) controller.onIntervalPressed(val);
                      },
                    ),
                  ),
                ),
              ),
              20.widthBox,
              Text(
                "day",
                style: TextStyle(
                  color: AppColor.darkText,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          20.heightBox,
          !controller.dateSelected
              ? Text(
                  "Select the Interval",
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontSize: 16,
                  ),
                )
              : Center(),
          QuantityPicker(controller: controller, keyButton3: keyButton3),
        ],
      ),
    );
  }
}
