import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/appeventhandler.dart';
import 'package:dailymoo/src/presentation/features/otp/controller/otp.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:velocity_x/velocity_x.dart';

class Body extends StatefulWidget {
  final bool isKeyboardVisible;
  final String phoneNo;
  final bool isError;
  final String path;
  final dynamic args;
  final String countryCode;

  final RoundedLoadingButtonController btnControllerOTP;
  final OtpController controller;
  Body({
    required this.isKeyboardVisible,
    required this.phoneNo,
    required this.isError,
    required this.btnControllerOTP,
    required this.controller,
    required this.path,
    required this.args,
    required this.countryCode,
  });

  @override
  _BodyState createState() => _BodyState();
}

class _BodyState extends State<Body> {
  var formKey = GlobalKey<FormState>();
  bool isResend = false;
  String errorMsg = "";

  // ignore: close_sinks
  StreamController<ErrorAnimationType> errorController =
      StreamController<ErrorAnimationType>();

  TextEditingController textEditingController = TextEditingController();
  String currentText = "";
  int resendCounter = 0;
  int _start = 30;
  final loadingNotifier = ValueNotifier<bool>(false);
  @override
  void initState() {
    super.initState();
    startTimer();
  }

  onPressed(String phone, String otp) async {
    widget.btnControllerOTP.start();
    // var result = await widget.controller.verifyOTP(phone: phone, otp: otp);
    var result;
    if (AppConstants.ENV == 'PROD') {
      result = await widget.controller.verifyOTP(phone: phone, otp: otp);
    } else {
      print('%%%%%%%%Hi');
      result = "Correct OTP";
    }

    if (result == "Correct OTP") {
      await widget.controller.prefCheck(
        phone: phone,
        context: context,
        args: widget.args,
        path: widget.path,
      );
    } else {
      widget.btnControllerOTP.reset();
      setState(() {
        errorMsg = result;
      });
    }
  }

  void startTimer() {
    const oneSec = const Duration(seconds: 1);
    if (mounted) {
      new Timer.periodic(oneSec, (Timer timer) {
        if (mounted) {
          setState(() {
            if (_start < 1) {
              timer.cancel();
              isResend = true;
            } else {
              _start = _start - 1;
            }
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 2,
          child: SizedBox(
            height: !widget.isKeyboardVisible ? 600 : 400,
            width: !widget.isKeyboardVisible ? 350 : 300,
            child: AspectRatio(
              aspectRatio: 1,
              child: Image.asset("assets/intro/otp.png"),
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "OTP Verification",
                style: TextStyle(
                  color: AppColor.darkText,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: <TextSpan>[
                    TextSpan(
                      text: 'We sent your code to ',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                      ),
                    ),
                    TextSpan(
                      text: '+${widget.countryCode}${widget.phoneNo}',
                      style: TextStyle(
                        color: Colors.black54,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              Form(
                key: formKey,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 30,
                  ),
                  child: PinCodeTextField(
                    enablePinAutofill: true,
                    showCursor: false,
                    autoFocus: false,
                    appContext: context,
                    length: 6,
                    pastedTextStyle: TextStyle(
                      color: AppColor.primaryColor,
                      fontSize: 12.0,
                      fontWeight: FontWeight.bold,
                    ),
                    animationType: AnimationType.fade,
                    pinTheme: PinTheme(
                      selectedColor: AppColor.primaryColor,
                      inactiveFillColor: Colors.white,
                      inactiveColor: Colors.grey,
                      activeColor: AppColor.primaryColor,
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(5),
                      fieldHeight: context.percentWidth * 10,
                      fieldWidth: context.percentWidth * 10,
                    ),
                    cursorColor: AppColor.testColor,
                    animationDuration: Duration(milliseconds: 300),
                    textStyle: TextStyle(
                      fontSize: 14.0,
                      color: Colors.grey,
                    ),
                    errorAnimationController: errorController,
                    controller: textEditingController,
                    keyboardType: TextInputType.number,
                    onCompleted: (v) {
                      FocusScope.of(context).requestFocus(FocusNode());
                    },
                    onChanged: (value) {
                      setState(() {
                        currentText = value;
                      });
                    },
                    autoDisposeControllers: true,
                  ),
                ),
              ),
              widget.isError
                  ? Text(
                      errorMsg,
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : SizedBox(),
              (resendCounter >= 2)
                  ? AutoSizeText(
                      "Try again after sometime",
                      maxLines: 1,
                    )
                  : isResend
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AutoSizeText("Didn't receive the code?",
                                maxLines: 1,
                                style: TextStyle(
                                  color: Colors.black54,
                                )),
                            SizedBox(
                              width: 5,
                            ),
                            GestureDetector(
                              onTap: () async {
                                Map<String, dynamic> props = {
                                  "cno": "${widget.phoneNo}",
                                  "resend-count": "$resendCounter",
                                };

                                AppEventHandler.sendEvent(
                                  eventName: "Resend OTP",
                                  eventValue: props,
                                );
                                startTimer();
                                setState(() {
                                  resendCounter++;
                                  isResend = !isResend;
                                  _start = 30;
                                });
                                await widget.controller
                                    .getOTP(
                                  cno: widget.phoneNo,
                                  attempt: resendCounter.toString(),
                                  action: "Send OTP",
                                  countryCode: widget.countryCode,
                                )
                                    .then((_) {
                                  // widget.btnControllerOTP.reset();
                                });
                              },
                              child: Text(
                                "RESEND",
                                style: TextStyle(
                                  color: AppColor.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          ],
                        )
                      : Text(
                          "Resend OTP in $_start",
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 16,
                          ),
                        ),
              // Column(
              //   children: [
              //     Padding(
              //       padding: EdgeInsets.symmetric(
              //         horizontal: 20,
              //       ),
              //       child: RoundedLoadingButton(
              //         controller: widget.btnControllerOTP,
              //         height: 60,
              //         width: 250,
              //         onPressed: () async {
              //           await onPressed(
              //               widget.phoneNo, textEditingController.text);
              //         },
              //         child: Padding(
              //           padding: EdgeInsets.symmetric(
              //             horizontal: 20,
              //           ),
              //           child: Row(
              //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //             children: <Widget>[
              //               Text(
              //                 'VERIFY',
              //                 style: TextStyle(color: Colors.white),
              //               ),
              //               Container(
              //                 padding: const EdgeInsets.all(8),
              //                 decoration: BoxDecoration(
              //                   borderRadius:
              //                       const BorderRadius.all(Radius.circular(20)),
              //                   color: AppColor.darkBack,
              //                 ),
              //                 child: Icon(
              //                   Icons.arrow_forward_ios,
              //                   color: AppColor.darkText,
              //                   size: 16,
              //                 ),
              //               )
              //             ],
              //           ),
              //         ),
              //         color: AppColor.primaryColor,
              //       ),
              //     ),
              //     SizedBox(
              //       height: 30,
              //     ),
              //   ],
              // ),

              Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20,
                    ),
                    child: ValueListenableBuilder<bool>(
                      valueListenable: loadingNotifier,
                      builder: (context, isLoading, child) {
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.primaryColor,
                            minimumSize: Size(250, 60),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            disabledBackgroundColor: AppColor.primaryColor,
                            disabledForegroundColor: Colors.white,
                          ),
                          onPressed: isLoading
                              ? null
                              : () async {
                                  loadingNotifier.value = true;
                                  try {
                                    await onPressed(widget.phoneNo,
                                        textEditingController.text);
                                  } finally {
                                    loadingNotifier.value = false;
                                  }
                                },
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                isLoading
                                    ? SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                  Colors.white),
                                        ),
                                      )
                                    : Text(
                                        'VERIFY',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(20)),
                                    color: AppColor.darkBack,
                                  ),
                                  child: Icon(
                                    Icons.arrow_forward_ios,
                                    color: AppColor.darkText,
                                    size: 16,
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
}
