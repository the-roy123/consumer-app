import 'package:dailymoo/src/core/app_color.dart';
import 'package:flutter/material.dart';

class TimeAlertBlock extends StatelessWidget {
  const TimeAlertBlock({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: AppColor.backgroudColor,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock_clock, color: Colors.green, size: 80),
                const SizedBox(height: 32),
                Text(
                  "Incorrect Date & Time",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green[900],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  "Your device's date and time are incorrect. Please set them automatically to continue using the app.",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.green[800],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
