import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/subscription/controller/subscription.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class QuantityPicker extends StatelessWidget {
  final SubscriptionController controller;
  final GlobalKey keyButton3;
  const QuantityPicker({
    Key? key,
    required this.controller,
    required this.keyButton3,
  }) : super(key: key);

  Widget _addsubButton({
    IconData? icon,
    Function()? onPressed,
    Key? key,
    bool enableAddButton = true,
    bool enableRemoveButton = true,
  }) {
    return MaterialButton(
      key: key,
      color: enableRemoveButton ? AppColor.primaryColor : Colors.grey,
      onPressed: onPressed,
      elevation: 5,
      child: Icon(
        icon,
        size: 24,
        color: Colors.white,
      ),
      padding: EdgeInsets.all(6),
      shape: CircleBorder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    var enableAddButton = true;
    var enableRemoveButton = controller.finalQ.toInt() > 1;

    if (controller.isBundle) {
      if (controller.finalQ > int.parse(controller.maxQty)) {
        enableAddButton = false;
      }
      if (controller.finalQ == 1) {
        enableRemoveButton = false;
      }
    } else {
      enableAddButton = true;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 10,
          ),
          child: Text(
            "Select quantity",
            style: TextStyle(
              color: Colors.black54,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _addsubButton(
              icon: Icons.remove,
              onPressed: () {
                if (enableRemoveButton) {
                  controller.onRemovePressed();
                }
              },
              enableRemoveButton: enableRemoveButton,
            ),
            SizedBox(
              height: 30,
              width: 30,
              child: Center(
                child: Text(
                  "${controller.finalQ.toInt()}",
                  style: TextStyle(
                    color: AppColor.darkText,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            _addsubButton(
              key: keyButton3,
              icon: Icons.add,
              onPressed: () {
                if (enableAddButton) {
                  controller.onAddPressed();
                }
              },
              enableAddButton: enableAddButton,
            )
          ],
        ),
        20.heightBox,
      ],
    );
  }
}
