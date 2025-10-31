import 'dart:async';
import 'package:dailymoo/src/presentation/shared/routeaware.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dailymoo/src/presentation/features/phoneauth/controller/phoneauth.dart';

import 'package:keyboard_actions/keyboard_actions.dart';
import 'widgets/phonedetails.dart';

class PhoneAuthScreen extends StatefulWidget {
  final String path;
  final args;

  const PhoneAuthScreen({Key? key, required this.path, required this.args})
      : super(key: key);
  @override
  _PhoneAuthScreenState createState() => _PhoneAuthScreenState();
}

class _PhoneAuthScreenState extends State<PhoneAuthScreen>
    with RouteAwareAnalytics {
  final formKey = GlobalKey<FormState>();
  final phoneKey = GlobalKey<FormState>();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  TextEditingController textEditingControllerNumber =
      new TextEditingController();
  bool isKeyboardVisible = false;
  late FocusNode _phoneEntry;

  KeyboardActionsConfig _buildConfig(BuildContext context) {
    return KeyboardActionsConfig(
      keyboardActionsPlatform: KeyboardActionsPlatform.IOS,
      keyboardBarColor: Colors.grey[200],
      nextFocus: false,
      actions: [
        KeyboardActionsItem(focusNode: _phoneEntry, toolbarButtons: [
          (node) {
            return TextButton(
              onPressed: () => node.unfocus(),
              child: Text(
                "DONE",
                style: TextStyle(color: Colors.black),
              ),
            );
            // return GestureDetector(
            //   onTap: () => node.unfocus(),
            //   child: Container(
            //     color: Colors.white,
            //     padding: EdgeInsets.all(5.0),
            //     child: Text(
            //       "DONE",
            //       style: TextStyle(color: Colors.black),
            //     ),
            //   ),
            // );
          }
        ]),
      ],
    );
  }

  @override
  void initState() {
    super.initState();
    //CleverTapPlugin.recordScreenView("Phone Auth Screen");
    _phoneEntry = FocusNode();
    Future.delayed(Duration.zero, () {
      var controller = context.read<PhoneAuthController>();
      controller.initValue();
      // TODO: Make this correct for international phone numbers.
      controller.getHints().then((_) {
        if (controller.hintText.isNotEmpty) {
          textEditingControllerNumber.text = controller.hintText;
        }
        // controller
        //     .askPhoneHint(action: "Send OTP", attempt: "0")
        //     .then((hintText) {
        //   if (hintText.isNotEmpty) {
        //     context.pushRoute(
        //       OtpScreenRoute(
        //         number: controller.hintText,
        //         path: widget.path,
        //         args: widget.args,
        //         signature: controller.appSignature,
        //         countryCode: controller.selectedCountryPhonecode,
        //       ),
        //     );
        //   }
        // });
      });
    });
  }

  @override
  AnalyticsRoute get route => AnalyticsRoute.phoneverification;

  @override
  Widget build(BuildContext context) {
    //isKeyboardVisible = KeyboardVisibilityProvider.isKeyboardVisible(context);
    return Scaffold(
      key: _scaffoldKey,
      resizeToAvoidBottomInset: true,
      body: Container(
        child: Container(
          decoration: BoxDecoration(
            image: !isKeyboardVisible
                ? DecorationImage(
                    image: AssetImage("assets/background_image.png"),
                    fit: BoxFit.fill,
                  )
                : null,
          ),
          child: SafeArea(
            child: Consumer<PhoneAuthController>(
              builder: (context, controller, child) => Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 1,
                    child: Center(
                      child: SizedBox(
                        height: !isKeyboardVisible ? 600 : 400,
                        width: !isKeyboardVisible ? 350 : 300,
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: Image.asset("assets/intro/login.png"),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: KeyboardActions(
                      config: _buildConfig(context),
                      child: PhoneDetails(
                        // btnControllerNumber: controller.btnctrl,
                        isAutoFill: controller.isAutoFill,
                        scaffoldKey: _scaffoldKey,
                        appSignature: controller.appSignature,
                        controller: controller,
                        textEditingControllerNumber:
                            textEditingControllerNumber,
                        path: widget.path,
                        args: widget.args,
                        phoneEntry: _phoneEntry,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
