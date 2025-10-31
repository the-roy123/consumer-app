import 'package:flutter/material.dart';

class BuildImage extends StatelessWidget {
  final String assetName;
  const BuildImage({required this.assetName});
  @override
  Widget build(BuildContext context) {
    // if (width > 600) {
    //   ScreenUtil.init(context, allowFontScaling: true);
    // } else {
    //   ScreenUtil.init(context,
    //       width: 480, height: 1040, allowFontScaling: true);
    // }
    return Align(
      child: Image.asset(
        'assets/intro/$assetName.png',
        width: 350,
      ),
      alignment: Alignment.bottomCenter,
    );
  }
}
