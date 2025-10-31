import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/presentation/features/subscription/controller/subscription.dart';

import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:dailymoo/src/presentation/shared/routeaware.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';

import 'widgets/choosefrequency.dart';
import 'widgets/producttitel.dart';
import 'widgets/showweak.dart';
import 'widgets/subscriptionpicker.dart';
import 'widgets/totalcard.dart';

class SubscriptionScreen extends StatefulWidget {
  final double screenRatio;
  final Product product;
  final String cutoff;
  const SubscriptionScreen({
    Key? key,
    required this.screenRatio,
    required this.product,
    required this.cutoff,
  }) : super(key: key);

  @override
  _SubscriptionScreenState createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen>
    with RouteAwareAnalytics, TickerProviderStateMixin {
  final formKey = GlobalKey<FormState>();
  GlobalKey keyButton1 = GlobalKey();
  GlobalKey keyButton2 = GlobalKey();
  GlobalKey keyButton3 = GlobalKey();
  bool isBundle = false;

  @override
  AnalyticsRoute get route => AnalyticsRoute.subscription;

  @override
  void initState() {
    isBundle = widget.product.isBundle;
    Future.delayed(Duration.zero, () {
      context.read<SubscriptionController>().setInitialValues(widget.product);
    });
    super.initState();
  }

  _selectDate(BuildContext context, bool isStart) async {
    final ThemeData theme = Theme.of(context);
    switch (theme.platform) {
      case TargetPlatform.android:
      case TargetPlatform.fuchsia:
      case TargetPlatform.linux:
      case TargetPlatform.windows:
        return buildMaterialDatePicker(context, isStart);
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        return buildCupertinoDatePicker(context, isStart);
    }
  }

  /// This builds material date picker in Android
  buildMaterialDatePicker(BuildContext context, bool isStart) async {
    var controller = context.read<SubscriptionController>();
    await controller.beforeDatePicker();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStart
          ? controller.currDate
          : controller.startDate.add(Duration(days: 1)),
      firstDate: isStart
          ? controller.currDate
          : controller.startDate.add(Duration(days: 1)),
      lastDate: controller.maxDate,
      fieldLabelText: 'Subscription date',
      fieldHintText: 'Month/Date/Year',
      errorFormatText: 'Enter valid date',
      errorInvalidText: 'Enter date in valid range',
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      helpText: 'Select Date',
      cancelText: 'Cancel',
      confirmText: 'Okay',
    );
    await controller.afterDatePicked(picked, isStart);
  }

  buildCupertinoDatePicker(BuildContext context, bool isStart) async {
    var controller = context.read<SubscriptionController>();
    await controller.beforeDatePicker();
    // DateTime minDate = isStart
    //     ? controller.currDate
    //     : controller.startDate.add(Duration(days: 1));
    // DateTime initialDate = minDate;
    // DateTime pickedDate = initialDate;
    showModalBottomSheet(
      context: context,
      builder: (BuildContext builder) {
        return ListView(
          shrinkWrap: true,
          children: [
            Row(
              children: [
                InkWell(
                  onTap: () {
                    controller.setEndDate(DateTime(0));
                    Navigator.of(context).pop();
                  },
                  child: Padding(
                    padding: EdgeInsets.all(
                      20,
                    ),
                    child: Text(
                      "Reset",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
                Spacer(),
                InkWell(
                  onTap: () async {
                    // await controller.afterDatePicked(pickedDate, isStart);
                    Navigator.of(context).pop();
                  },
                  child: Padding(
                    padding: EdgeInsets.all(
                      20,
                    ),
                    child: Text(
                      "Okay",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            AspectRatio(
              aspectRatio: 1,
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                onDateTimeChanged: (picked) async {
                  await controller.afterDatePicked(picked, isStart);
                },
                initialDateTime: isStart
                    ? DateTime(controller.currDate.year,
                        controller.currDate.month, controller.currDate.day)
                    : DateTime(
                        controller.startDate.year,
                        controller.startDate.month,
                        controller.startDate.day + 1),
                maximumYear: controller.startDate.year.toInt() + 1,
                minimumDate: isStart
                    ? DateTime(controller.currDate.year,
                        controller.currDate.month, controller.currDate.day)
                    : DateTime(
                        controller.startDate.year,
                        controller.startDate.month,
                        controller.startDate.day + 1),
              ),
            ),
          ],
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
            child: Consumer<SubscriptionController>(
              builder: (context, controller, child) => Stack(
                children: [
                  ListView(
                    children: [
                      PageHeader(
                        header:
                            widget.product.isBundle ? 'Order' : 'Subscription',
                        subHeader: widget.product.isBundle ? null : 'add',
                        shouldPop: true,
                      ),
                      //PageHeader(
                      //header: 'Subscription',
                      //subHeader: 'add',
                      //shouldPop: true,
                      //),
                      ProductTitel(
                        product: widget.product,
                        cutoff: true,
                      ),
                      Visibility(
                        visible: !isBundle,
                        child: ChooseFrequency(controller: controller),
                      ),
                      //ChooseFrequency(controller: controller),
                      Visibility(
                        visible: isBundle,
                        child: Center(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.0),
                              color: AppColor.secondaryColor,
                            ),
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Text(
                                'This is a one time order',
                                style: TextStyle(
                                  color: AppColor.darkText,
                                  fontSize: 17.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      ShowWeak(
                        controller: controller,
                        keyButton3: keyButton3,
                        keyButton2: keyButton2,
                        formKey: formKey,
                      ),
                      controller.showQuantityError
                          ? SizedBox(
                              height: 30,
                              child: Center(
                                child: Text(
                                  "Please set the quantity to at least 1.",
                                  style: TextStyle(
                                    color: Colors.redAccent,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            )
                          : 20.heightBox,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Center(
                          child: Text(
                            'Order before ${controller.cutoffFormat} to get items delivered next day.',
                            // textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColor.darkText,
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ),
                      ),
                      Visibility(
                        visible: isBundle,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 16.0),
                              child: Text('This product contains:'),
                            ),
                            ListView.builder(
                              physics: ClampingScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: widget.product.bundleProductIds.length,
                              itemBuilder: (context, index) {
                                return FutureBuilder(
                                  future: controller.getProductFromId(
                                      pid: widget
                                          .product.bundleProductIds[index]),
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState ==
                                            ConnectionState.done &&
                                        snapshot.hasData) {
                                      var _product = snapshot.data as Product;
                                      return ProductTitel(
                                          product: _product,
                                          cutoff: false,
                                          key: ValueKey(_product.id));
                                    } else {
                                      return SizedBox();
                                    }
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      10.heightBox,
                      Visibility(
                        visible: !isBundle,
                        child: SubScriptionPicker(
                          selectdate: _selectDate,
                          controller: controller,
                        ),
                      ),
                      100.heightBox,
                    ],
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: TotalCard(
                      controller: controller,
                      product: widget.product,
                      screenRatio: widget.screenRatio,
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
