import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/app_events.dart';
import 'package:dailymoo/src/core/appeventhandler.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/presentation/features/addmoney/ui/add_money_screen.dart';
import 'package:dailymoo/src/presentation/features/newcheckout/controller/newcheckout.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:velocity_x/velocity_x.dart';

import 'widgets/header.dart';
import 'widgets/producttitel.dart';
import 'widgets/selectaddress.dart';
import 'widgets/subsummary.dart';
import 'widgets/titel.dart';
import 'widgets/totalcard.dart';
import 'widgets/wallet.dart';

class NewCheckoutScreen extends StatefulWidget {
  final Product product;
  final Map<String, dynamic> subMap;
  final String startFrom;
  final String endOn;
  final List<int> weekQuantity;
  final screenRatio;
  final List<Map<String, String>> finalMap;
  final bool? isModifying;
  final String? adid;
  final String cutoff;

  const NewCheckoutScreen({
    Key? key,
    required this.subMap,
    required this.startFrom,
    required this.weekQuantity,
    this.screenRatio,
    required this.endOn,
    required this.finalMap,
    this.isModifying,
    this.adid,
    required this.product,
    required this.cutoff,
  }) : super(key: key);

  @override
  _NewCheckoutScreenState createState() => _NewCheckoutScreenState();
}

class _NewCheckoutScreenState extends State<NewCheckoutScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  // RoundedLoadingButtonController _buttonController =
  //     new RoundedLoadingButtonController();

  modifyDialog() {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              10,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                "assets/lottie/pending.json",
                height: 150,
                width: 150,
                controller: _controller,
                onLoaded: (composition) {
                  // Configure the AnimationController with the duration of the
                  // Lottie file and start the animation.
                  _controller
                    ..duration = composition.duration
                    ..forward();
                },
              ),
              Text(
                "You have an active subscription of ${widget.product.name}!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColor.darkText,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              20.heightBox,
              Text(
                "Kindly modify the subscription.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
              20.heightBox,
              ElevatedButton(
                onPressed: () {
                  Get.offAll(() => GlobalNavBar(index: 2));
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(80, 40),
                  backgroundColor: AppColor.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Center(
                  child: Text(
                    "Modify",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  notAvailableDialog() {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              10,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                "assets/lottie/pending.json",
                height: 150,
                width: 150,
                controller: _controller,
                onLoaded: (composition) {
                  _controller
                    ..duration = composition.duration
                    ..forward();
                },
              ),
              Text(
                "Your current address is mapped in a different region",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColor.darkText,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              20.heightBox,
              Text(
                "Kindly add a new address in the selected region",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
              20.heightBox,
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(80, 40),
                  backgroundColor: AppColor.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Center(
                  child: Text(
                    "Okay",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      context.read<NewCheckoutController>().initValue();
      context.read<NewCheckoutController>().getLocalProducts();
      context.read<NewCheckoutController>().getUserInfo(
            pid: widget.product.id == null ? "" : widget.product.id!,
            adid: widget.adid,
            finalMap: widget.finalMap,
            isModifying:
                widget.isModifying == null ? false : widget.isModifying!,
            subMap: widget.subMap,
            cutoff: widget.cutoff,
            notAvailableDialog: notAvailableDialog,
            modifyDialog: modifyDialog,
            product: widget.product,
          );
      context.read<NewCheckoutController>().calculateBalance(
            finalMap: widget.finalMap,
            isModifying:
                widget.isModifying == null ? false : widget.isModifying!,
            subMap: widget.subMap,
            cutoff: widget.cutoff,
            product: widget.product,
          );
    });
    super.initState();
    _controller = AnimationController(vsync: this);

    Map<String, dynamic> props = {
      "pname": widget.product.pname,
      "frequency": widget.subMap["frequency"],
      "quantity": widget.subMap["quantity"],
      "startdate": "2021-04-09",
    };
    if ((widget.subMap["frequency"].contains("Customize"))) {
      props["days"] = widget.subMap["days"];
    }
    // if (widget.isModifying == null ? false : widget.isModifying!) {
    //   CleverTapPlugin.recordEvent("Product Modify Checkout", props);
    // } else {
    AppEventHandler.sendEvent(eventName: AppEvents.CHECKOUT, eventValue: {
      "pname": widget.product.pname,
      "frequency": widget.subMap["frequency"],
      "quantity": widget.subMap["quantity"],
    });
    // }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<Widget?> subDialog(String balance, String message) {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              10,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                (message.contains("created"))
                    ? "assets/lottie/successful.json"
                    : "assets/lottie/pending.json",
                height: 150,
                width: 150,
                controller: _controller,
                onLoaded: (composition) {
                  // Configure the AnimationController with the duration of the
                  // Lottie file and start the animation.
                  _controller
                    ..duration = composition.duration
                    ..forward();
                },
              ),
              Text(
                message.contains("modify")
                    ? "Modified!"
                    : message.contains("done")
                        ? "Done!"
                        : message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColor.darkText,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              20.heightBox,
              (message.contains("already"))
                  ? Center()
                  : Text(
                      "Your balance is $balance.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 18,
                      ),
                    ),
              20.heightBox,
              ElevatedButton(
                onPressed: () {
                  if (message.contains("created")) {
                    Get.offAll(() => GlobalNavBar(index: 0));
                  } else {
                    Get.offAll(() => GlobalNavBar(index: 2));
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(80, 40),
                  backgroundColor: AppColor.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Center(
                  child: Text(
                    "Okay",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Future<Widget?> warnDialog() {
    var controller = context.read<NewCheckoutController>();
    int bal =
        controller.minBalance + int.parse(controller.walletBalance.order!);
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              10,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                "assets/lottie/pending.json",
                height: 150,
                width: 150,
                controller: _controller,
                onLoaded: (composition) {
                  // Configure the AnimationController with the duration of the
                  // Lottie file and start the animation.
                  _controller
                    ..duration = composition.duration
                    ..forward();
                },
              ),
              Text(
                "Low Balance",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.orangeAccent,
                  fontSize: 16,
                ),
              ),
              RichText(
                text: TextSpan(
                  text: "Minimum balance required for your subscription is\n",
                  children: [
                    WidgetSpan(
                      child: Icon(
                        Icons.currency_rupee,
                        size: 16,
                        color: AppColor.primaryColor,
                      ),
                    ),
                    TextSpan(
                      text: "$bal",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColor.primaryColor,
                        fontSize: 16,
                      ),
                    ),
                  ],
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      color: Colors.black54,
                      fontSize: 14,
                    ),
                  ),
                ),
                textAlign: TextAlign.center,
              ),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 14,
                  ),
                  children: [
                    TextSpan(text: "Current Balance is "),
                    WidgetSpan(
                      child: Icon(
                        Icons.currency_rupee,
                        size: 16,
                        color: Colors.orangeAccent,
                      ),
                    ),
                    TextSpan(
                      text: "${controller.walletBalance.balance}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.orangeAccent,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      style: TextButton.styleFrom(
                        minimumSize: Size(80, 40),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        side: BorderSide(
                          width: 1,
                          color: Colors.grey,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "Cancel",
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 16,
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AddMoneyScreen(
                              wallet: controller.walletBalance,
                            ),
                          ),
                        ).then((v) async {
                          Navigator.of(context).pop();
                          await context
                              .read<NewCheckoutController>()
                              .reloadBalance();
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(100, 40),
                        backgroundColor: AppColor.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "Add",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Future<Widget?> minOrderDialog() {
    var controller = context.read<NewCheckoutController>();
    int bal =
        int.parse(controller.walletBalance.order!) + controller.minBalance;
    int minBal =
        (int.parse(controller.walletBalance.order!) + controller.minBalance) -
            int.parse(controller.walletBalance.balance!);
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              10,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                "assets/lottie/pending.json",
                height: 150,
                width: 150,
                controller: _controller,
                onLoaded: (composition) {
                  // Configure the AnimationController with the duration of the
                  // Lottie file and start the animation.
                  _controller
                    ..duration = composition.duration
                    ..forward();
                },
              ),
              Text(
                "Low Balance",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.orangeAccent,
                  fontSize: 16,
                ),
              ),
              SizedBox(
                height: 8,
              ),
              Text(
                "You have existing subscription, kindly recharge!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                  fontSize: 14,
                ),
              ),
              RichText(
                text: TextSpan(
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      color: Colors.black54,
                      fontSize: 14,
                    ),
                  ),
                  children: [
                    TextSpan(
                      text: "Minimum balance required for your next order is\n",
                    ),
                    WidgetSpan(
                      child: Icon(
                        Icons.currency_rupee,
                        size: 16,
                        color: AppColor.primaryColor,
                      ),
                    ),
                    TextSpan(
                      text: "$bal",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColor.primaryColor,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              RichText(
                text: TextSpan(
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      color: Colors.black54,
                      fontSize: 14,
                    ),
                  ),
                  children: [
                    TextSpan(text: "Current Balance is "),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Icon(
                        Icons.currency_rupee,
                        size: 14,
                        color: Colors.black54,
                      ),
                    ),
                    TextSpan(
                      text: "${controller.walletBalance.balance}, ",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextSpan(text: "add "),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Icon(
                        Icons.currency_rupee,
                        size: 14,
                        color: Colors.black54,
                      ),
                    ),
                    TextSpan(
                      text: "$minBal",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextSpan(text: " more to subscribe this product"),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              20.heightBox,
              ElevatedButton(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AddMoneyScreen(
                        wallet: controller.walletBalance,
                      ),
                    ),
                  ).then((v) async {
                    Navigator.of(context).pop();
                    await context.read<NewCheckoutController>().reloadBalance();
                  });
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(100, 40),
                  backgroundColor: AppColor.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Center(
                  child: Text(
                    "Okay",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Container(
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/background_image.png"),
              fit: BoxFit.fill,
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Stack(
              children: [
                Consumer<NewCheckoutController>(
                  builder: (context, controller, child) {
                    return controller.appState == AppState.Busy
                        ? Loader()
                        : Stack(
                            children: [
                              ListView(
                                physics: BouncingScrollPhysics(),
                                children: [
                                  Titel(),
                                  10.heightBox,
                                  SelectAddress(
                                    isModifying: widget.isModifying == null
                                        ? false
                                        : widget.isModifying!,
                                    adid:
                                        widget.adid == null ? "" : widget.adid!,
                                    controller: controller,
                                    cutoff: widget.cutoff,
                                    finalMap: widget.finalMap,
                                    subMap: widget.subMap,
                                    pid: widget.product.id == null
                                        ? ""
                                        : widget.product.id!,
                                    modifyDialog: modifyDialog,
                                    notAvailableDialog: notAvailableDialog,
                                    product: widget.product,
                                  ),
                                  10.heightBox,
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Header(
                                        name: widget.product.isBundle
                                            ? 'Order details'
                                            : "Subscription Details",
                                      ),
                                      ProductTitel(
                                        product: widget.product,
                                        cutoff: true,
                                      ),
                                    ],
                                  ),
                                  10.heightBox,
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Header(
                                        name: widget.product.isBundle
                                            ? 'Order Summary'
                                            : "Subscription Summary",
                                        //name: "Subscription Summary",
                                      ),
                                      SubSummary(
                                        subMap: widget.subMap,
                                        controller: controller,
                                        endOn: widget.endOn,
                                        isModifying: widget.isModifying == null
                                            ? false
                                            : widget.isModifying!,
                                        startFrom: widget.startFrom,
                                        weekQuantity: widget.weekQuantity,
                                      )
                                    ],
                                  ),
                                  10.heightBox,
                                  Wallet(controller: controller),
                                  100.heightBox,
                                ],
                              ),
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: TotalCard(
                                  minOrderDialog: minOrderDialog,
                                  subDialog: subDialog,
                                  product: widget.product,
                                  warnDialog: warnDialog,
                                  controller: controller,
                                  // buttonController: _buttonController,
                                  isModifying: widget.isModifying == null
                                      ? false
                                      : widget.isModifying!,
                                  startFrom: widget.startFrom,
                                  subMap: widget.subMap,
                                ),
                              ),
                            ],
                          );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
