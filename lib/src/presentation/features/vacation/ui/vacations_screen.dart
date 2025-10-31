import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/vacation/controller/vacation.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:dailymoo/src/presentation/shared/routeaware.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:velocity_x/velocity_x.dart';

import 'widgets/calender.dart';

class VacationScreen extends StatefulWidget {
  final vacationfrom;
  final vacationto;

  const VacationScreen(
      {Key? key, required this.vacationfrom, required this.vacationto})
      : super(key: key);
  @override
  _VacationScreenState createState() => _VacationScreenState();
}

class _VacationScreenState extends State<VacationScreen>
    with TickerProviderStateMixin, RouteAwareAnalytics {
  final ValueNotifier<bool> _isLoading = ValueNotifier<bool>(false);
  DateFormat formatter = DateFormat('EEE d MMM yyyy');
  DateFormat sendFormat = DateFormat('yyyy-MM-dd');
  // RoundedLoadingButtonController _controller =
  //     new RoundedLoadingButtonController();
  // RoundedLoadingButtonController _okayController =
  //     new RoundedLoadingButtonController();
  late AnimationController _acontroller;

  @override
  void initState() {
    super.initState();
    _acontroller = AnimationController(vsync: this);
    Future.delayed(Duration.zero, () async {
      context.read<VacationController>().initValue();
      context
          .read<VacationController>()
          .setVacationDates(widget.vacationfrom, widget.vacationto);
      await context.read<VacationController>().checkVacationDate();
      context.read<VacationController>().checkVacation();
    });
  }

  @override
  void dispose() {
    _acontroller.dispose();
    super.dispose();
  }

  @override
  AnalyticsRoute get route => AnalyticsRoute.vacation;

  Future<Widget?> subDialog(Map<String, String> vacation) {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          // shape: RoundedRectangleBorder(
          //   borderRadius: BorderRadius.circular(
          //     30,
          //   ),
          // ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                "assets/lottie/successful.json",
                height: 150,
                width: 150,
                controller: _acontroller,
                onLoaded: (composition) {
                  // Configure the AnimationController with the duration of the
                  // Lottie file and start the animation.
                  _acontroller
                    ..duration = composition.duration
                    ..forward();
                },
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "Vacation Added!",
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 10,
              ),
              TextButton(
                style: TextButton.styleFrom(
                  minimumSize: Size(80, 40),
                  backgroundColor: AppColor.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pop(vacation);
                },
                child: Text(
                  "Okay",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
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
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_image.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: Consumer<VacationController>(
            builder: (context, controller, child) => Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    PageHeader(
                      shouldPop: true,
                      subHeader: 'add',
                      header: 'Vacation',
                    ),
                    Calender(
                        controller: controller,
                        // okayController: _okayController
                        ),
                  ],
                ),
                Column(
                  children: [
                    AutoSizeText(
                      "${formatter.format(controller.startDate)} - ${formatter.format(controller.endDate)}",
                      style: TextStyle(
                        color: AppColor.darkText,
                        fontSize: 16,
                      ),
                      maxFontSize: 16,
                      maxLines: 1,
                    ),
                    10.heightBox,
                    AutoSizeText(
                      "Your delivery will resume from ${formatter.format(controller.endDate.add(Duration(days: 1)))}",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      maxLines: 2,
                    ),
                    Padding(
                      padding: EdgeInsets.all(20),
                      child: controller.vacationfrom.year == 0
                          ? ValueListenableBuilder<bool>(
                              valueListenable: _isLoading,
                              builder: (context, isLoading, _) {
                                return SizedBox(
                                  height: 60,
                                  width: 360,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColor.primaryColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      disabledBackgroundColor:
                                          AppColor.primaryColor,
                                      disabledForegroundColor: Colors.white,
                                    ),
                                    onPressed: isLoading
                                        ? null
                                        : () async {
                                            _isLoading.value = true;
                                            try {
                                              final value =
                                                  await controller.addVacation(
                                                startDate: sendFormat.format(
                                                    controller.startDate),
                                                endDate: sendFormat
                                                    .format(controller.endDate),
                                              );

                                              if (value) {
                                                await subDialog({
                                                  "vacationfrom":
                                                      sendFormat.format(
                                                          controller.startDate),
                                                  "vacationto":
                                                      sendFormat.format(
                                                          controller.endDate),
                                                });
                                              }
                                            } finally {
                                              _isLoading.value = false;
                                            }
                                          },
                                    child: isLoading
                                        ? SizedBox(
                                            width: 24,
                                            height: 24,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                      Colors.white),
                                            ),
                                          )
                                        : Text(
                                            "\+ Add",
                                            style: TextStyle(
                                                fontSize: 18,
                                                color: Colors.white),
                                          ),
                                  ),
                                );
                              },
                            )
                          : Column(
                              children: [
                                Stack(
                                  children: [
                                    Text(
                                      '📌 Update Request: Kindly delete existing vacation details before updating. Thank you!',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: AppColor.darkText,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
