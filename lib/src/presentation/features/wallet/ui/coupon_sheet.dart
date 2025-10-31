import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/wallet/controller/cashfree_wallet.dart';
import 'package:flutter/material.dart';

import 'package:lottie/lottie.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';

class CouponSheet extends StatefulWidget {
  final String amount;

  const CouponSheet({Key? key, required this.amount}) : super(key: key);
  @override
  _CouponSheetState createState() => _CouponSheetState();
}

class _CouponSheetState extends State<CouponSheet>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  TextEditingController couponController = new TextEditingController();

  // RoundedLoadingButtonController _couponButtonController =
  //     new RoundedLoadingButtonController();
  late AnimationController _controller;
  String couponMessage = "";
  String validity = "";
  String appliedCoupon = "";
  bool isInvalid = false;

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

  String validatecoupon(String value) {
    if (!value.isNotEmpty) {
      return "Enter valid coupon!";
    }
    return "";
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            // mainAxisSize: MainAxisSize.min,
            children: [
              _titleText(context),
              _body(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _titleText(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 20,
        horizontal: 10,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "apply",
                style: TextStyle(
                  color: AppColor.darkText,
                  fontSize: 18,
                ),
              ),
              Text(
                "Coupon",
                style: TextStyle(
                  color: AppColor.darkText,
                  fontWeight: FontWeight.bold,
                  fontSize: 21,
                ),
              ),
            ],
          ),
          Spacer(),
          MaterialButton(
            color: Colors.grey.shade200,
            shape: CircleBorder(),
            child: Icon(
              Icons.close,
              color: Colors.grey.shade600,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _box(),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(
              colors: [
                Colors.grey.shade100,
                Colors.grey.shade200,
              ],
            ),
          ),
          child: Row(
            children: [
              Flexible(
                flex: 5,
                child: Form(
                  key: _formKey,
                  child: TextFormField(
                    controller: couponController,
                    // validator: validatecoupon,
                    decoration: InputDecoration(
                      hintText: 'Enter Coupon Code',
                      border: InputBorder.none,
                      hintStyle: TextStyle(
                        color: Colors.black54,
                      ),
                      focusedBorder: InputBorder.none,
                      contentPadding: EdgeInsets.all(
                        16,
                      ),
                      enabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                    ),
                  ),
                ),
              ),
              Flexible(
                  flex: 2,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 8,
                    ),
                    // child: RoundedLoadingButton(
                    //   controller: _couponButtonController,
                    //   height: 40,
                    //   color: AppColor.primaryColor,
                    //   onPressed: () async {
                    //     if (couponController.text.isNotEmpty) {
                    //       await CashFreeWalletController()
                    //           .getCoupons(
                    //               coupon: couponController.text,
                    //               amount: widget.amount)
                    //           .then((c) {
                    //         if (c.status == "valid") {
                    //           setState(() {
                    //             isInvalid = false;
                    //             validity = c.status ?? "";
                    //             couponMessage = c.msg ?? "";
                    //             _couponButtonController.reset();
                    //           });
                    //           Navigator.of(context).pop(c);
                    //         } else {
                    //           setState(() {
                    //             isInvalid = true;
                    //             validity = c.status ?? "";
                    //             couponMessage = c.msg ?? "";
                    //             _couponButtonController.reset();
                    //           });
                    //         }
                    //       });
                    //     } else {
                    //       setState(() {
                    //         couponMessage = "Enter valid coupon";
                    //         isInvalid = true;
                    //       });
                    //       _couponButtonController.reset();
                    //     }
                    //   },
                    //   child: Padding(
                    //     padding: EdgeInsets.symmetric(
                    //       horizontal: 20,
                    //     ),
                    //     child: Text(
                    //       "Apply",
                    //       style: TextStyle(
                    //         color: Colors.white,
                    //         fontSize: 14,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ))
            ],
          ),
        ),
        isInvalid ? _box() : Center(),
        isInvalid
            ? Text(
                "$couponMessage",
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: Colors.redAccent,
                  fontSize: 14,
                ),
              )
            : Center(),
        _box(),
        Lottie.asset(
          "assets/lottie/scratch.json",
          height: 150,
          width: 150,
          repeat: false,
        ),
        _box(),
        _box(),
      ],
    );
  }

  Widget _box() {
    return SizedBox(
      height: 20,
    );
  }
}
