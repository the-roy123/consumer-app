import 'package:dailymoo/src/presentation/features/subscription/controller/subscription.dart';
import 'package:flutter/material.dart';

import 'oninterval.dart';
import 'quantitypicker.dart';
import 'smallpicker.dart';

class ShowWeak extends StatelessWidget {
  final SubscriptionController controller;
  final GlobalKey keyButton3;
  final GlobalKey keyButton2;
  final GlobalKey<FormState> formKey;
  const ShowWeak({
    Key? key,
    required this.controller,
    required this.keyButton3,
    required this.keyButton2,
    required this.formKey,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget child = Container();
    if (controller.selectedChoice == controller.frequency[0] ||
        controller.selectedChoice == controller.frequency[2] ||
        controller.selectedChoice == controller.frequency[3]) {
      child = QuantityPicker(controller: controller, keyButton3: keyButton3);
    } else if (controller.selectedChoice == controller.frequency[1]) {
      child = SmallPicker(
        controller: controller,
        keyButton2: keyButton2,
        keyButton3: keyButton3,
      );
    } else {
      child = OnInterval(
        formKey: formKey,
        controller: controller,
        keyButton3: keyButton3,
      );
    }
    return child;
  }
}
