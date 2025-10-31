import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class NoOrder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 200,
            width: 200,
            child: Center(
              child: Lottie.asset(
                "assets/lottie/empty_bag.json",
              ),
            ),
          ),
          Text(
            "No orders",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black54,
            ),
          )
        ],
      ),
    );
  }
}
