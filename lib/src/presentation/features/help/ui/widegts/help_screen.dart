import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/presentation/features/help/controller/help.dart';
import 'package:dailymoo/src/presentation/features/help/ui/help_support.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import 'faq_screen.dart';

class HelpScreen extends StatefulWidget {
  final String username;
  final String email;
  final String cno;

  const HelpScreen(
      {Key? key,
      required this.username,
      required this.email,
      required this.cno})
      : super(key: key);

  @override
  _HelpScreenState createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  void initState() {
    super.initState();
    //CleverTapPlugin.recordScreenView("FAQ Screen");
    Future.delayed(Duration.zero, () {
      context.read<HelpController>().getSharedPref();
    });
  }

  _launchEmail() async {
    Uri _emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'support.dailymoo@milkmantra.com',
    );
    if (await canLaunch(_emailLaunchUri.toString())) {
      await launch(_emailLaunchUri.toString());
    } else {
      throw 'Could not launch $_emailLaunchUri';
    }
  }

  // _launchUrl(String? number) async {
  //   String url = "tel:$number";
  //   if (await canLaunch(url)) {
  //     await launch(url);
  //   } else {
  //     throw 'Could not launch $url';
  //   }
  // }

  _launchUrl(String? number) async {
    if (number == null || number.isEmpty) {
      print("Invalid phone number.");
      return;
    }

    final Uri uri = Uri.parse("tel:$number");
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      print("Could not launch $uri");
    }
  }

  @override
  Widget build(BuildContext context) {
    //ScreenUtil.init(context, width: 480, height: 1040, allowFontScaling: true);
    //CleverTapPlugin.recordScreenView("Help Screen");

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_image.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
          ),
          child: NotificationListener<OverscrollIndicatorNotification>(
            // ignore: missing_return
            onNotification: (overscroll) {
              overscroll.disallowIndicator();
              return true;
            },
            child: ListView(
              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                PageHeader(
                  shouldPop: true,
                  subHeader: 'help',
                  header: '& Support',
                ),
                _queries(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _queries(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        AutoSizeText(
          "Have any queries?",
          style: TextStyle(
            color: Colors.black54,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
          textAlign: TextAlign.left,
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => FaqScreen()),
            );
          },
          child: Card(
            elevation: 4,
            child: SizedBox(
              height: 60,
              width: double.infinity,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 20,
                  ),
                  child: AutoSizeText(
                    "App & Troubleshooting",
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 10),
        AutoSizeText(
          "Need more help?",
          style: TextStyle(
            color: Colors.black54,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
          textAlign: TextAlign.left,
        ),
        Consumer<HelpController>(builder: (context, controller, child) {
          return GestureDetector(
            onTap: () async {
              final helpController = context.read<HelpController>();
              await helpController.checkData();
              String? customerNum = helpController.customerNumber;

              print('Customer number: $customerNum');

              if (customerNum != null && customerNum.isNotEmpty) {
                _launchUrl(customerNum);
              } else {
                print("Customer number is not available.");
              }
            },
            child: Card(
              elevation: 4,
              child: SizedBox(
                height: 60,
                width: double.infinity,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: 20,
                    ),
                    child: AutoSizeText(
                      "Call us",
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
        SizedBox(height: 10),
        GestureDetector(
          onTap: () {
            Get.to(() => HelpSupportScreen(
                  username: widget.username,
                  email: widget.email,
                  cno: widget.cno,
                ));
          },
          child: Card(
            elevation: 4,
            child: SizedBox(
              height: 60,
              width: double.infinity,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 20,
                  ),
                  child: AutoSizeText(
                    "Chat",
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 10),
        GestureDetector(
          onTap: () {
            _launchEmail();
          },
          child: Card(
            elevation: 4,
            child: SizedBox(
              height: 60,
              width: double.infinity,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 20,
                  ),
                  child: AutoSizeText(
                    "Write to us",
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
