import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/subscription/controller/subscription.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class ChooseFrequency extends StatelessWidget {
  const ChooseFrequency({
    Key? key,
    required this.controller,
  }) : super(key: key);
  final SubscriptionController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          10.heightBox,
          AutoSizeText(
            "Select Delivery Days",
            style: TextStyle(
              color: Colors.black54,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
            textAlign: TextAlign.left,
          ),
          10.heightBox,
          Center(
            child: Wrap(
              spacing: 10,
              children: controller.frequency
                  .map(
                    (item) => Container(
                      padding: EdgeInsets.all(2),
                      child: ChoiceChip(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        avatar: null,
                        showCheckmark: false,
                        backgroundColor: Color.fromARGB(255, 216, 216, 216),
                        side: BorderSide.none,
                        label: Text(
                          item,
                          style: TextStyle(
                            color: (controller.selectedChoice == item)
                                ? Colors.white
                                : AppColor.darkText,
                            fontSize: 14,
                          ),
                        ),
                        selected: controller.selectedChoice == item,
                        selectedColor: AppColor.primaryColor,
                        onSelected: (selected) {
                          controller.onFrequencySelected(item);
                        },
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
