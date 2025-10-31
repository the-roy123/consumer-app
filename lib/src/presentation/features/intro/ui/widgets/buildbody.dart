import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:flutter/material.dart';

class BuildBody extends StatelessWidget {
  final String title;
  const BuildBody({required this.title});

  @override
  Widget build(BuildContext context) {
    var bodyStyle = TextStyle(
      color: AppColor.darkText,
      fontSize: 18,
    );
    return Padding(
      padding: EdgeInsets.symmetric(
        //vertical: ScreenUtil().setWidth(0),
        horizontal: 10,
      ),
      child: AutoSizeText(
        title,
        textAlign: TextAlign.center,
        style: bodyStyle,
        maxLines: 3,
      ),
    );
  }
}
