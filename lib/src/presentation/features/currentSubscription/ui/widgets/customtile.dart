import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart' as appColor;
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/humanize.dart' as humanize;
import 'package:dailymoo/src/infrastructure/models/currentsubmodel.dart';
import 'package:dailymoo/src/presentation/features/currentSubscription/controller/currentsubscription.dart';
import 'package:dailymoo/src/presentation/features/currentSubscription/currentsubdetails/ui/current_sub_details.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:velocity_x/velocity_x.dart';

import 'icon.dart';
import 'iscustomized.dart';

class CustomTile extends StatefulWidget {
  final Subscription subscription;
  final CurrentSubscriptionController controller;
  const CustomTile({
    Key? key,
    required this.subscription,
    required this.controller,
  }) : super(key: key);

  @override
  _CustomTileState createState() => _CustomTileState();
}

class _CustomTileState extends State<CustomTile> {
  List<int?> weekQuantity = [];
  List<int?> modifiedQuantity = [];
  Map<String, String> _getPrefilledFreq = {
    "Everyday": "Everyday",
    "Customize": "Someday",
    "One-Time": "One Day",
    "On-Interval(Every 2nd day)": "Alternate Days",
  };
  String status = "";
  Color? statusColor;
  bool isPaused = false;
  List<String> weekDays = ["S", "M", "T", "W", "T", "F", "S"];
  // RoundedLoadingButtonController _okayController =
  //     new RoundedLoadingButtonController();

  Future _orderDialog(
    BuildContext context,
    Subscription subscription,
    String freq,
  ) {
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
      builder: (BuildContext context) {
        return CurrentSubscriptionDetails(
          subscription: widget.subscription,
          isPaused: (subscription.status == "Paused") ? true : false,
          frequency: freq,
          productCategory: widget.controller.productCategory,
        );
      },
    );
  }

  final ValueNotifier<bool> _isOkayLoading = ValueNotifier(false);

  Future<Widget?> confirmDialog() {
    //double width = MediaQuery.of(context).size.width;
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              10,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AutoSizeText(
                  "You're currently on vacation, delete vacation to modify subscription.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                  maxLines: 2,
                ),
                10.heightBox,
                AutoSizeText(
                  "Are you sure you want to delete vacation?",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                  maxLines: 2,
                ),
                10.heightBox,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.grey,
                        minimumSize: Size(100, 40),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                          side: BorderSide(
                            color: Colors.grey,
                            width: 1,
                            style: BorderStyle.solid,
                          ),
                        ),
                      ),
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    // RoundedLoadingButton(
                    //   elevation: 0,
                    //   onPressed: () async {
                    //     var result = await widget.controller.deleteVacation();
                    //     if (result) {
                    //       Navigator.pop(context);
                    //       _okayController.reset();
                    //     } else {
                    //       _okayController.error();
                    //     }
                    //   },
                    //   height: 40,
                    //   width: 100,
                    //   color: appColor.AppColor.primaryColor,
                    //   child: Text(
                    //     "Okay",
                    //     style: TextStyle(
                    //       color: Colors.white,
                    //       fontSize: 16,
                    //     ),
                    //   ),
                    //   controller: _okayController,
                    // ),
                    ValueListenableBuilder<bool>(
                      valueListenable: _isOkayLoading,
                      builder: (context, isLoading, _) {
                        return SizedBox(
                          height: 40,
                          width: 100,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: appColor.AppColor.primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              disabledBackgroundColor: AppColor.primaryColor,
                              disabledForegroundColor: Colors.white,
                            ),
                            onPressed: isLoading
                                ? null
                                : () async {
                                    _isOkayLoading.value = true;
                                    var result = await widget.controller
                                        .deleteVacation();
                                    _isOkayLoading.value = false;

                                    if (result) {
                                      Navigator.pop(context);
                                    }
                                  },
                            child: isLoading
                                ? SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          Colors.white),
                                    ),
                                  )
                                : Text(
                                    "Okay",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                    ),
                                  ),
                          ),
                        );
                      },
                    )
                  ],
                )
              ],
            ),
          ),
        );
      },
      // ignore: missing_return
    ).then((value) {
      if (value != null) {
        setState(() {});
      }
      return null;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Print the subscription value
    double width = MediaQuery.of(context).size.width;
    String f = widget.subscription.product!.first.frequency!;
    String frequency;
    DateTime date = widget.subscription.startdate!;
    DateFormat formatter = DateFormat('dd MMMM yy');
    String formatted = formatter.format(date);
    if (f.contains("One")) {
      frequency = "One Time";
    } else if (f.contains("Everyday")) {
      frequency = "Everyday";
    } else if (f.contains("Customize")) {
      frequency = "Customize";
      weekQuantity = widget.subscription.product![0].days!;
      modifiedQuantity = widget.subscription.product![0].modify!;
    } else if (f.contains("Alternate")) {
      frequency = "Alternate Days";
    } else {
      String day = f.replaceAll(new RegExp(r'[^0-9]'), '');
      String frDay = humanize.ordinal(int.parse(day));
      frequency = (f.contains("On-Interval") && !f.contains("2"))
          ? "Every $frDay Day"
          : _getPrefilledFreq[f]!;
    }
    if (widget.subscription.status == "Inactive") {
      status = "Inactive";
      statusColor = Colors.red;
    } else if (widget.subscription.status == "Paused") {
      status = "Paused";
      isPaused = true;
      statusColor = Colors.orange;
    } else if (widget.subscription.status == "Vacation") {
      status = "Vacation";
      statusColor = Colors.blue;
    } else {
      status = "Active";
      statusColor = appColor.AppColor.primaryColor;
    }

    return Card(
      color: appColor.AppColor.backgroudColor,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "$frequency${(f.contains("One")) ? " ($formatted)" : ""}",
                    style: TextStyle(
                      color: appColor.AppColor.darkText,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SubIcon(
                    image: widget.subscription.product![0].pid!,
                    quantity: widget.subscription.product![0].quantity!,
                    controller: widget.controller,
                  ),
                ],
              ),
            ),
            if (frequency == "Customize" && width > 600)
              Expanded(
                child: IsCustomized(
                  days: weekQuantity,
                  modify: modifiedQuantity,
                  weekDays: weekDays,
                ),
              ),
          ],
        ),
        onTap: () {
          if (status != "Vacation") {
            _orderDialog(context, widget.subscription, frequency)
                .then((value) async {
              if (value == "Success") {
                await widget.controller.getCurrentOrders();
              }
            });
          } else {
            confirmDialog();
          }
        },
        trailing: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: statusColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}
