import 'package:flutter/material.dart';

import 'package:lottie/lottie.dart';
import 'package:velocity_x/velocity_x.dart';

class LoaderWithBG extends StatefulWidget {
  @override
  _LoaderWithBGState createState() => _LoaderWithBGState();
}

class _LoaderWithBGState extends State<LoaderWithBG> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent.withOpacity(0.60),
      body: SafeArea(
        child: SizedBox(
          height: context.screenHeight,
          width: context.screenWidth,
          child: Center(
            child: Container(
              color: Colors.transparent,
              height: 80,
              width: 80,
              child: Lottie.asset("assets/lottie/loader.json"),
            ),
          ),
        ),
      ),
    );
  }
}
