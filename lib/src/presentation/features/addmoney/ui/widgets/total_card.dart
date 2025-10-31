//import 'package:dailymoo/src/core/app_color.dart';
//import 'package:dailymoo/src/presentation/features/addmoney/controller/addmoney.dart';
//import 'package:flutter/material.dart';
//import 'package:flutter/services.dart';

//class TotalCard extends StatelessWidget {
//const TotalCard(this.controller, {Key? key}) : super(key: key);

//final AddMoneyController controller;

//@override
//Widget build(BuildContext context) {
//return DecoratedBox(
//decoration: BoxDecoration(
//color: Colors.white,
//borderRadius: const BorderRadius.only(
//topLeft: Radius.circular(10),
//topRight: Radius.circular(10),
//),
//boxShadow: [
//BoxShadow(
//offset: const Offset(0, -15),
//blurRadius: 20,
//color: Colors.grey.withOpacity(0.15),
//)
//],
//),
//child: Padding(
//padding: const EdgeInsets.symmetric(
//horizontal: 12,
//vertical: 6,
//),
//child: Column(
//children: [
//Row(
//children: [
//const Flexible(
//child: Text(
//"₹ ",
//style: TextStyle(
//color: AppColor.primaryColor,
//fontWeight: FontWeight.bold,
//fontSize: 18,
//),
//),
//),
//Flexible(
//flex: 4,
//child: TextField(
//controller: controller.textFieldController,
//cursorColor: AppColor.primaryColor,
//textInputAction: TextInputAction.done,
//style: const TextStyle(
//color: AppColor.primaryColor,
//fontWeight: FontWeight.bold,
//fontSize: 18,
//),
//decoration: InputDecoration(
//hintText: "Enter Amount",
//hintStyle: TextStyle(
//color: Colors.grey.shade400,
//// fontWeight: FontWeight.bold,
//fontSize: 14),
//border: InputBorder.none,
//disabledBorder: const UnderlineInputBorder(
//borderSide: BorderSide(
//color: Colors.grey,
//width: 1.0,
//),
//),
//enabledBorder: const UnderlineInputBorder(
//borderSide: BorderSide(
//color: AppColor.secondaryColor,
//width: 1.0,
//),
//),
//contentPadding:
//const EdgeInsets.symmetric(horizontal: 10),
//// enabled: (textFieldController.text.isNotEmpty),
//),
//// autofocus: true,
//keyboardType: const TextInputType.numberWithOptions(),
//inputFormatters: <TextInputFormatter>[
//FilteringTextInputFormatter.digitsOnly,
//],
//onChanged: (value) {
//controller.setTopUpAmount(int.parse(value));
//setState(() {
//// textFieldController.text = value;
//topUpAmount =
//int.parse(controller.textFieldController.text);
//assert(topUpAmount is int);
//if (coup.status == "valid") {
//AppEventHandler.sendEvent(
//eventName: AppEvents.COUPON_SUCCESS,
//eventValue: {
//"Coupon": controller.textFieldController.text,
//"details": coup.toJson(),
//},
//);
//if (topUpAmount >=
//int.parse((coup.minimumAmount!.isEmpty
//? coup.minimumAmount!
//: "0"))) {
//isLower = false;
//} else {
//isLower = true;
//}
//}
//});
//},
//),
//),
//const Spacer(),
//Visibility(
//visible: widget.wallet.activateCoupon == "1",
//child: Flexible(
//flex: 2,
//child: GestureDetector(
//onTap: () {
//// print("Tap");
//// if (!coupApplied) {
//if (controller.textFieldController.text.isNotEmpty) {
//return showCouponSheet(
//controller.textFieldController.text)
//.then((c) {
//coup = c as Coupons;
//couponValidity = coup.status ?? "invalid";
//if (couponValidity == "valid") {
//setState(() {
//couponMessage = coup.msg!;
//appliedCoupon = coup.coupon!;
//});
//} else {
//setState(() {
//coup = Coupons();
//});
//}
//});
//} else {
//Fluttertoast.showToast(msg: "Enter amount");
//}
//// }
//},
//child: const Align(
//alignment: Alignment.centerRight,
//child: Text(
//"Apply coupon",
//// textAlign: TextAlign.right,
//style: TextStyle(
//color: Colors.black54,
//fontSize: 14,
//),
//),
//),
//),
//),
//),
//],
//),
//Container(
//color: AppColor.primaryColor,
//height: 1,
//width: double.infinity,
//),
//const SizedBox(height: 16),
//(couponValidity == "valid")
//? (isLower)
//? Text(
//"${coup.minMsg}",
//// textAlign: TextAlign.right,
//style: const TextStyle(
//color: Colors.redAccent, fontSize: 12),
//)
//: Text(
//"$couponMessage",
//// textAlign: TextAlign.right,
//style: const TextStyle(
//color: AppColor.primaryColor,
//fontSize: 12,
//),
//)
//: const Center(),
//(couponValidity == "valid")
//? const SizedBox(height: 16)
//: const Center(),
//_addMoneyButton(context, controller),
//const SizedBox(height: 10),
//// Platform.isIOS
////     ? SizedBox(
////         height: 30,
////       )
////     : Center(),
//],
//),
//),
//);
//}
//}
