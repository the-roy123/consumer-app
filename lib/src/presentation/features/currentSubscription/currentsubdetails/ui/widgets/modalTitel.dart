import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/infrastructure/models/currentsubmodel.dart';
import 'package:flutter/material.dart';

class ModalTitel extends StatelessWidget {
  final Subscription subscription;
  final String frequency;
  ModalTitel({required this.subscription, required this.frequency});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "subscription",
                  style: TextStyle(
                    color: AppColor.darkText,
                    fontSize: 18,
                  ),
                ),
                Text(
                  "${subscription.id}",
                  style: TextStyle(
                    color: AppColor.darkText,
                    fontWeight: FontWeight.bold,
                    fontSize: 21,
                  ),
                ),
              ],
            ),
            Spacer(),
            MaterialButton(
              color: Colors.grey.shade200,
              shape: CircleBorder(),
              child: Icon(
                Icons.close,
                color: Colors.grey.shade600,
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AutoSizeText(
              "$frequency",
              style: TextStyle(
                color: AppColor.darkText,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
              maxLines: 1,
            ),
            AutoSizeText(
              subscription.address!.isNotEmpty
                  ? "${subscription.address!.first!["label"]}, ${subscription.address!.first!["address"] ?? subscription.address!.first!["addr"]}"
                  : " ",
              style: TextStyle(
                color: AppColor.darkText,
                fontSize: 14,
              ),
              maxLines: 2,
            ),
          ],
        )
      ],
    );
  }
}
