import 'package:flutter/material.dart';

import 'package:lottie/lottie.dart';

class Loader extends StatefulWidget {
  @override
  _LoaderState createState() => _LoaderState();
}

class _LoaderState extends State<Loader> {
  late double width;

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;

    // if (width > 600) {
    //   ScreenUtil.init(context, allowFontScaling: true);
    // } else {
    //   ScreenUtil.init(context,
    //       width: 480, height: 1040, allowFontScaling: true);
    // }
    return Center(
      child: Container(
        color: Colors.transparent,
        height: 80,
        width: 80,
        child: Lottie.asset("assets/lottie/loader.json"),
      ),
    );
  }
}
