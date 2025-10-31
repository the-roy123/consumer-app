import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/help/ui/help_support.dart';
import 'package:dailymoo/src/presentation/features/phoneauth/controller/phoneauth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HelpModal extends StatelessWidget {
  DateTime currentTime = DateTime.now();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 20,
          ),
          Align(
            alignment: Alignment.center,
            child: Text(
              "Need Help?",
              textDirection: TextDirection.ltr,
              style: TextStyle(
                color: AppColor.darkText,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
          SizedBox(
            height: 40,
          ),
          currentTime.hour > 9 && currentTime.hour < 19
              ? ElevatedButton(
                  onPressed: () {
                    context.read<PhoneAuthController>().launchUrl();
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 60),
                    backgroundColor: AppColor.primaryColor,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        color: AppColor.primaryColor,
                        width: 1,
                        style: BorderStyle.solid,
                      ),
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.phone,
                        color: Colors.white,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        "Call Us",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                )
              : SizedBox(),
          SizedBox(
            height: 20,
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HelpSupportScreen(
                    username: "",
                    email: "",
                    cno: "",
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              minimumSize: Size(double.infinity, 60),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: AppColor.primaryColor,
                  width: 1,
                  style: BorderStyle.solid,
                ),
                borderRadius: BorderRadius.circular(50),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.chat,
                  color: AppColor.darkText,
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  currentTime.hour > 9 && currentTime.hour < 19
                      ? "Chat"
                      : "Report",
                  style: TextStyle(
                    color: AppColor.darkText,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20,
          ),
          ElevatedButton(
            onPressed: () {
              context.read<PhoneAuthController>().launchEmail();
            },
            style: ElevatedButton.styleFrom(
              minimumSize: Size(double.infinity, 60),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: AppColor.primaryColor,
                  width: 1,
                  style: BorderStyle.solid,
                ),
                borderRadius: BorderRadius.circular(50),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.email,
                  color: AppColor.darkText,
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  "Write to us",
                  style: TextStyle(
                    color: AppColor.darkText,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
