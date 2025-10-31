import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:sms_autofill/sms_autofill.dart';

import 'package:dailymoo/src/presentation/features/otp/controller/otp.dart';

import 'widgets/body.dart';

class OtpScreen extends StatefulWidget {
  final String number;
  final String path;
  final args;
  final String signature;
  final String countryCode;

  const OtpScreen({
    Key? key,
    required this.number,
    required this.path,
    required this.args,
    required this.signature,
    required this.countryCode,
  }) : super(key: key);
  @override
  _OtpScreenState createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> with CodeAutoFill {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  // RoundedLoadingButtonController _btnControllerOTP =
  //     new RoundedLoadingButtonController();
  TextEditingController textEditingController = TextEditingController();
  // ignore: close_sinks
  StreamController<ErrorAnimationType> errorController =
      StreamController<ErrorAnimationType>();

  // int resendCounter = 0;

  String phoneNo = "";
  String text = '';

  bool isError = false;
  String otpCode = "";
  String appSignature = "";
  bool isKeyboardVisible = false;

  @override
  void codeUpdated() async {
    setState(() {
      otpCode = code!;
      textEditingController.text = code!;
      // _btnControllerOTP.start();
    });
  }

  @override
  void initState() {
    super.initState();
    //CleverTapPlugin.recordScreenView("OTP Verify Screen");
    // if (widget.number.length > 10) {
    //   phoneNo = widget.number;
    // } else {
    //   phoneNo = "+91${widget.number}";
    // }
    appSignature = widget.signature;
    Future.delayed(Duration.zero, () {
      if (!Platform.isIOS) {
        context.read<OtpController>().initValue();
        context.read<OtpController>().listenCode();
        context.read<OtpController>().getReferrealDetails();
      }
    });
  }

  @override
  void dispose() {
    SmsAutoFill().unregisterListener();
    cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //isKeyboardVisible = KeyboardVisibilityProvider.isKeyboardVisible(context);
    return Scaffold(
      key: _scaffoldKey,
      body: Container(
        decoration: BoxDecoration(
          image: !isKeyboardVisible
              ? DecorationImage(
                  image: AssetImage("assets/background_image.png"),
                  fit: BoxFit.fill,
                )
              : null,
        ),
        child: SafeArea(
          child: Consumer<OtpController>(
            builder: (context, controller, child) => Body(
              isKeyboardVisible: isKeyboardVisible,
              // btnControllerOTP: _btnControllerOTP,
              phoneNo: widget.number,
              isError: isError,
              controller: controller,
              path: widget.path,
              args: widget.args,
              countryCode: widget.countryCode,
            ),
          ),
        ),
      ),
    );
  }
}
