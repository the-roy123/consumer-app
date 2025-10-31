import 'package:dailymoo/src/core/app_color.dart';
import 'package:flutter/material.dart';

class BuildTitel extends StatelessWidget {
  final String titel;
  const BuildTitel({required this.titel});

  @override
  Widget build(BuildContext context) {
    var titleStyle = TextStyle(
      color: AppColor.primaryColor,
      fontWeight: FontWeight.bold,
      fontSize: 24,
    );
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 30),
      child: Text(
        titel,
        textAlign: TextAlign.center,
        style: titleStyle,
      ),
    );
  }
}
