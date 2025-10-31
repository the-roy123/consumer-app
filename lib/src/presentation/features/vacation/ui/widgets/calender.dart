import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/vacation/controller/vacation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:velocity_x/velocity_x.dart';

class Calender extends StatelessWidget {
  final VacationController controller;
  // final RoundedLoadingButtonController okayController;
  const Calender(
      {Key? key, required this.controller,
      //  required this.okayController
       })
      : super(key: key);

  Future<Widget?> confirmDialog(BuildContext context) {
    final ValueNotifier<bool> _isLoading = ValueNotifier<bool>(false);
    print('NewStartDate2 ${controller.startDate}');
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
              Text(
                "Are you sure you want to delete this vacation?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),
              10.heightBox,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    style: TextButton.styleFrom(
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
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  10.widthBox,
                  // RoundedLoadingButton(
                  //   elevation: 0,
                  //   onPressed: () async {
                  //     await controller.deleteVacation().then((value) {
                  //       if (value) {
                  //         Navigator.pop(context);
                  //         Navigator.pop(context, {
                  //           "vacationfrom": "",
                  //           "vacationto": "",
                  //         });
                  //       } else {
                  //         okayController.error();
                  //       }
                  //     });
                  //   },
                  //   height: 40,
                  //   width: 100,
                  //   color: AppColor.primaryColor,
                  //   child: Text(
                  //     "Okay",
                  //     style: TextStyle(
                  //       color: Colors.white,
                  //       fontSize: 16,
                  //     ),
                  //   ),
                  //   controller: okayController,
                  // ),
                  ValueListenableBuilder<bool>(
                    valueListenable: _isLoading,
                    builder: (context, isLoading, _) {
                      return SizedBox(
                        height: 40,
                        width: 100,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            backgroundColor: AppColor.primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            disabledBackgroundColor: AppColor.primaryColor,
                            disabledForegroundColor: Colors.white,
                          ),
                          onPressed: isLoading
                              ? null
                              : () async {
                                  _isLoading.value = true;
                                  try {
                                    final value =
                                        await controller.deleteVacation();
                                    if (value) {
                                      Navigator.pop(context);
                                      Navigator.pop(context, {
                                        "vacationfrom": "",
                                        "vacationto": "",
                                      });
                                    }
                                  } finally {
                                    _isLoading.value = false;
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
        );
      },
    );
  }

  _selectDate(BuildContext context, bool isStart) async {
    final ThemeData theme = Theme.of(context);
    //assert(theme.platform != null);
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
    DateTime s;
    // DateFormat format = DateFormat("HH:mm");
    // DateTime one = format.parse(format.format(controller.currDate));
    // DateTime two = format.parse(controller.cuttoff);
    // if (two.difference(one).isNegative) {
    //   s = controller.currDate.add(Duration(days: controller.dayJump));
    // } else {
    //   s = controller.currDate.add(Duration(days: 1));
    // }
    s = controller.currDate.add(Duration(days: controller.dayJump));
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStart ? s : controller.startDate,
      firstDate: isStart
          ? ((controller.startDate.isAfter(s)) ? s : controller.startDate)
          : controller.startDate,
      lastDate: controller.startDate.add(Duration(days: 90)),
      fieldLabelText: 'Subscription date',
      fieldHintText: 'Month/Date/Year',
      errorFormatText: 'Enter valid date',
      errorInvalidText: 'Enter date in valid range',
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      helpText: 'Select Date', // Can be used as title
      cancelText: 'Cancel',
      confirmText: 'Okay',
    );
    if (picked != null) {
      if (isStart) {
        controller.setStartDate(picked);
        controller.setEndDate(picked.add(Duration(days: 1)));
      } else {
        controller.setEndDate(picked);
      }
    }
  }

  buildCupertinoDatePicker(BuildContext context, bool isStart) async {
    DateTime s;
    // DateFormat format = DateFormat("HH:mm");
    // DateTime one = format.parse(format.format(controller.currDate));
    // DateTime two = format.parse(controller.cuttoff);
    // if (two.difference(one).isNegative) {
    //   s = controller.currDate.add(Duration(days: 2));
    // } else {
    //   s = controller.currDate.add(Duration(days: 1));
    // }
    s = controller.currDate.add(Duration(days: controller.dayJump));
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
                  onTap: () {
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
            Container(
              height: MediaQuery.of(context).size.height / 3,
              width: MediaQuery.of(context).size.width,
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                onDateTimeChanged: (picked) {
                  if (isStart) {
                    controller.setStartDate(picked);
                    controller.setEndDate(picked.add(Duration(days: 1)));
                  } else {
                    controller.setEndDate(picked);
                  }
                },
                initialDateTime: isStart ? s : controller.startDate,
                minimumDate: isStart
                    ? ((controller.startDate.isAfter(s))
                        ? s
                        : controller.startDate)
                    : controller.startDate,
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    DateFormat formatter = DateFormat('EEE d MMM yyyy');
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: Column(
        children: [
          !(controller.vacationfrom.year == 0)
              ? Column(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            text: "Your current vacation is from ",
                            style: TextStyle(
                              color: AppColor.darkText,
                              fontSize: 15,
                            ),
                            children: [
                              TextSpan(
                                text:
                                    "\n${formatter.format(controller.vacationfrom)}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColor.darkText,
                                  fontSize: 16,
                                ),
                              ),
                              TextSpan(
                                text: (controller.vacationto !=
                                        controller.vacationfrom)
                                    ? " till "
                                    : " - ",
                                style: TextStyle(
                                  color: AppColor.darkText,
                                  fontSize: 15,
                                ),
                              ),
                              TextSpan(
                                text: (controller.vacationto.year != 0)
                                    ? "${formatter.format(controller.vacationto)}"
                                    : "",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColor.darkText,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextButton(
                          style: TextButton.styleFrom(
                            minimumSize: Size(100, 40),
                            backgroundColor: AppColor.primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          onPressed: () {
                            confirmDialog(context);
                          },
                          child: Text(
                            "Delete Vacation",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        )
                      ],
                    ),
                    20.heightBox,
                  ],
                )
              : Center(),
          Card(
            elevation: 4,
            child: Container(
              height: 60,
              padding: const EdgeInsets.only(left: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Flexible(
                    flex: 1,
                    fit: FlexFit.tight,
                    child: Text(
                      "Start Date ",
                      style: TextStyle(
                        color: AppColor.darkText,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  Flexible(
                    flex: 2,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        AutoSizeText(
                          "${formatter.format(controller.startDate)}",
                          style: TextStyle(
                            color: AppColor.darkText,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                          maxLines: 1,
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.calendar_today,
                            size: 19,
                            color: AppColor.primaryColor,
                          ),
                          // onPressed: () => _selectDate(context, true),
                          onPressed: controller.vacationfrom.year != 0
                              ? null
                              : () => _selectDate(context, true),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          20.heightBox,
          Card(
            elevation: 4,
            child: Container(
              height: 60,
              padding: const EdgeInsets.only(left: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Flexible(
                    flex: 1,
                    fit: FlexFit.tight,
                    child: Text(
                      "End Date ",
                      style: TextStyle(
                        color: AppColor.darkText,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  Flexible(
                    flex: 2,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        AutoSizeText(
                          "${formatter.format(controller.endDate)}",
                          style: TextStyle(
                            color: AppColor.darkText,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                          maxLines: 1,
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.calendar_today,
                            size: 19.0,
                            color: AppColor.primaryColor,
                          ),
                          // onPressed: () => _selectDate(context, false),
                          onPressed: controller.vacationfrom.year != 0
                              ? null 
                              : () => _selectDate(context, false),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          10.heightBox,
          AutoSizeText(
            "Select same date in start and stop if you want vacation for one day.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
            maxLines: 2,
          )
        ],
      ),
    );
  }
}
