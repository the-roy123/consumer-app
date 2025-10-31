import 'package:dailymoo/src/core/styles.dart';
import 'package:flutter/material.dart';

class TitelText extends StatefulWidget {
  @override
  _TitelTextState createState() => _TitelTextState();
}

class _TitelTextState extends State<TitelText> {
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.symmetric(
          //horizontal: 20,
          vertical: 20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "current",
              style: AppTextStyle.smallHeader,
            ),
            Text("Subscriptions", style: AppTextStyle.bigHeader),
          ],
        ),
      ),
    );
  }
}
