import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/styles.dart';
import 'package:flutter/material.dart';

class PageHeader extends StatelessWidget {
  const PageHeader(
      {Key? key, required this.header, this.subHeader, required this.shouldPop})
      : super(key: key);

  final String? subHeader;
  final String header;
  final bool shouldPop;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 20.0,
      ),
      child: Row(
        children: [
          shouldPop
              ? IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(
                    Icons.arrow_back_ios,
                    color: AppColor.darkText,
                  ),
                )
              : SizedBox(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              subHeader != null
                  ? AutoSizeText(
                      subHeader!,
                      style: AppTextStyle.smallHeader,
                      maxFontSize: 18.0,
                    )
                  : SizedBox(),
              AutoSizeText(
                header,
                style: AppTextStyle.bigHeader,
                maxFontSize: 22.0,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
