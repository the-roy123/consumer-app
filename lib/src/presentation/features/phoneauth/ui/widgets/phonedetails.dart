import 'package:country_picker/country_picker.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/util.dart';
import 'package:dailymoo/src/presentation/features/otp/ui/otp_screen.dart';
import 'package:dailymoo/src/presentation/features/phoneauth/controller/phoneauth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:velocity_x/velocity_x.dart';

import 'helpmodal.dart';

class PhoneDetails extends StatefulWidget {
  final bool isAutoFill;
  // final RoundedLoadingButtonController btnControllerNumber;
  final GlobalKey<ScaffoldState> scaffoldKey;
  final PhoneAuthController controller;
  final String appSignature;
  final TextEditingController textEditingControllerNumber;
  final String path;
  final args;
  final FocusNode phoneEntry;
  const PhoneDetails({
    required this.isAutoFill,
    required this.controller,
    // required this.btnControllerNumber,
    required this.scaffoldKey,
    required this.appSignature,
    required this.textEditingControllerNumber,
    required this.path,
    required this.args,
    required this.phoneEntry,
  });
  @override
  _PhoneDetailsState createState() => _PhoneDetailsState();
}

class _PhoneDetailsState extends State<PhoneDetails> {
  final phoneKey = GlobalKey<FormState>();

  showHelp() {
    return showModalBottomSheet(
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(
            10,
          ),
          topRight: Radius.circular(
            10,
          ),
        ),
      ),
      context: context,
      builder: (BuildContext _context) {
        return HelpModal();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: 10,
        bottom: 10,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Login",
            style: TextStyle(
              color: AppColor.darkText,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              children: <TextSpan>[
                TextSpan(
                  text: 'We will send you an ',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
                TextSpan(
                  text: 'One Time Password ',
                  style: TextStyle(
                    color: Colors.black54,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                TextSpan(
                  text: 'on this mobile number',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 18,
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 20,
            ),
            child: Form(
              key: phoneKey,
              child: TextFormField(
                //hint removed
                maxLengthEnforcement: MaxLengthEnforcement.enforced,
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                //validator: validateMobile,
                controller: widget.textEditingControllerNumber,

                textInputAction: TextInputAction.done,
                buildCounter: (context,
                        {required currentLength,
                        required isFocused,
                        maxLength}) =>
                    SizedBox(),
                maxLength: 10,
                focusNode: widget.phoneEntry,
                onFieldSubmitted: (value) => widget.phoneEntry.unfocus(),
                onEditingComplete: () => widget.phoneEntry.unfocus(),
                onChanged: (val) {
                  // widget.btnControllerNumber.reset();
                  // if (val.length == 10) {
                  //   FocusScope.of(context).requestFocus(FocusNode());
                  // }
                },
                decoration: InputDecoration(
                  labelText: "Phone No.",
                  prefix: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(Utils.countryCodeToEmoji(
                          widget.controller.selectedCountryCode)),
                      5.widthBox,
                      "+${widget.controller.selectedCountryPhonecode}"
                          .text
                          .make(),
                      5.widthBox,
                    ],
                  ).onTap(() {
                    showCountryPicker(
                      context: context,
                      showPhoneCode: true,
                      countryFilter: ['IN'],
                      showSearch: false,
                      onSelect: (Country country) {
                        widget.controller.onCountrySelect(country);
                      },
                    );
                  }),
                  // prefixIcon: Icon(
                  //   Icons.phone_iphone,
                  //   color: Colors.grey,
                  // ),
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 15,
          ),
          Container(
            padding: EdgeInsets.symmetric(
              vertical: 5,
            ),
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                text: 'Any Problem?',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                ),
                children: <TextSpan>[
                  TextSpan(
                    text: ' Contact Customer Care',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColor.primaryColor,
                      fontSize: 15,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        showHelp();
                      },
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          // Flexible(
          //   child: Padding(
          //     padding: EdgeInsets.symmetric(
          //       horizontal: 20,
          //     ),
          //     child: RoundedLoadingButton(
          //       controller: widget.btnControllerNumber,
          //       height: 60,
          //       width: 250,
          //       onPressed: () async {
          //         if (phoneKey.currentState!.validate() &&
          //             widget.textEditingControllerNumber.text.isNotEmpty &&
          //             widget.textEditingControllerNumber.text.length >= 10) {
          //           // String number;
          //           // if (widget.textEditingControllerNumber.text.length > 10) {
          //           //   number = widget.textEditingControllerNumber.text
          //           //       .substring(3);
          //           // } else {
          //           //   number = widget.textEditingControllerNumber.text;
          //           // }
          //           await context
          //               .read<PhoneAuthController>()
          //               .sendOTP(
          //                 cno: widget.textEditingControllerNumber.text,
          //                 action: "Send OTP",
          //                 attempt: "0",
          //                 signature: widget.appSignature,
          //               )
          //               .then((value) {
          //             widget.btnControllerNumber.reset();
          //             Get.to(
          //               () => OtpScreen(
          //                 number: widget.textEditingControllerNumber.text,
          //                 path: widget.path,
          //                 args: widget.args,
          //                 signature: widget.appSignature,
          //                 countryCode:
          //                     widget.controller.selectedCountryPhonecode,
          //               ),
          //             );
          //           });
          //         } else {
          //           widget.btnControllerNumber.reset();
          //           ScaffoldMessenger.of(context).showSnackBar(
          //             SnackBar(
          //               backgroundColor: Colors.red,
          //               content: Text(
          //                 'Please enter valid phone number',
          //                 style: TextStyle(color: Colors.white),
          //               ),
          //             ),
          //           );
          //         }
          //       },
          //       child: Padding(
          //         padding: EdgeInsets.symmetric(
          //           horizontal: 20,
          //         ),
          //         child: Row(
          //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //           children: <Widget>[
          //             Text(
          //               'NEXT',
          //               style: TextStyle(color: Colors.white),
          //             ),
          //             Container(
          //               padding: const EdgeInsets.all(8),
          //               decoration: BoxDecoration(
          //                 borderRadius:
          //                     const BorderRadius.all(Radius.circular(20)),
          //                 color: AppColor.darkBack,
          //               ),
          //               child: Icon(
          //                 Icons.arrow_forward_ios,
          //                 color: AppColor.darkText,
          //                 size: 16,
          //               ),
          //             )
          //           ],
          //         ),
          //       ),
          //       color: AppColor.primaryColor,
          //     ),
          //   ),
          // ),
          Flexible(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: ValueListenableBuilder<bool>(
                valueListenable: ValueNotifier<bool>(false),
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
                            if (phoneKey.currentState!.validate() &&
                                widget.textEditingControllerNumber.text
                                    .isNotEmpty &&
                                widget.textEditingControllerNumber.text
                                        .length >=
                                    10) {
                              isLoading = true; 

                              try {
                                await context
                                    .read<PhoneAuthController>()
                                    .sendOTP(
                                      cno: widget
                                          .textEditingControllerNumber.text,
                                      action: "Send OTP",
                                      attempt: "0",
                                      signature: widget.appSignature,
                                    );

                                Get.to(
                                  () => OtpScreen(
                                    number:
                                        widget.textEditingControllerNumber.text,
                                    path: widget.path,
                                    args: widget.args,
                                    signature: widget.appSignature,
                                    countryCode: widget
                                        .controller.selectedCountryPhonecode,
                                  ),
                                );
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Colors.red,
                                    content: Text(
                                      'Error sending OTP. Please try again.',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                );
                              } finally {
                                isLoading = false;
                              }
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Colors.red,
                                  content: Text(
                                    'Please enter valid phone number',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              );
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
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : Text(
                                  'NEXT',
                                  style: TextStyle(color: Colors.white),
                                ),
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(20)),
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
          ),
        ],
      ),
    );
  }
}
