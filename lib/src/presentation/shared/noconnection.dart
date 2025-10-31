import 'package:dailymoo/src/core/app_color.dart';
import 'package:flutter/material.dart';

import 'package:lottie/lottie.dart';

class NoConnection extends StatefulWidget {
  @override
  _NoConnectionState createState() => _NoConnectionState();
}

class _NoConnectionState extends State<NoConnection>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          30,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Lottie.asset(
            "assets/lottie/no_connection.json",
            height: 150,
            width: 150,
            //controller: _controller,
            // onLoaded: (composition) {
            //   // Configure the AnimationController with the duration of the
            //   // Lottie file and start the animation.
            //   _controller
            //     ..duration = composition.duration
            //     ..forward();
            // },
          ),
          Text(
            "No Internet!",
            style: TextStyle(
              color: AppColor.darkText,
              fontSize: 18,
            ),
          ),
          Text(
            "Please turn on Wifi or Mobile Data",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 16,
            ),
          ),
          SizedBox(
            height: 20,
          ),
          TextButton(
            style: TextButton.styleFrom(
              minimumSize: Size(80, 40),
              backgroundColor: AppColor.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: () {
              setState(() {
                // Your refresh logic here
              });
            },
            child: Text(
              "Refresh",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          )
        ],
      ),
    );
  }
}
