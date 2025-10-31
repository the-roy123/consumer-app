import 'dart:convert';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:badges/badges.dart' as badges;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/infrastructure/models/weekly_subscription.dart';
import 'package:dailymoo/src/presentation/features/home/controller/home.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:velocity_x/velocity_x.dart';

class BadgedCard extends StatefulWidget {
  final String icon;
  final int quantity;
  final String id;
  final int index;
  final List<WeekDay?> dayList;
  final String name;
  final String sid;
  final String day;
  final ItemScrollController controller;
  final String freq;
  final String weekday;
  final String vacationStatus;

  const BadgedCard({
    Key? key,
    required this.icon,
    required this.quantity,
    required this.id,
    required this.index,
    required this.dayList,
    required this.name,
    required this.sid,
    required this.day,
    required this.controller,
    required this.freq,
    required this.weekday,
    required this.vacationStatus,
  }) : super(key: key);

  @override
  _BadgedCardState createState() => _BadgedCardState();
}

class _BadgedCardState extends State<BadgedCard> with TickerProviderStateMixin {
  WeekDay? clickIndex;
  bool isClicked = false;
  int _currentCount = 0;
  int quantity = 0;
  String icon = "";
  String accessToken = '';
  // RoundedLoadingButtonController _buttonController =
  //     new RoundedLoadingButtonController();
  late bool isOneTime;
  String sendFreq = 'Everytime';
  late bool deleteItem;
  late AnimationController _controller;

  Future updateWeeklyOrder() async {
    SharedPreferences _shared = await SharedPreferences.getInstance();
    String v = _shared.getString('appVer')!;

    var queryParams = {
      'access_token': '$accessToken',
      'pid': '${widget.id}',
      'quantity': '$_currentCount',
      'day': isOneTime ? '${widget.weekday}' : '${widget.day}',
      'sid': '${widget.sid}',
      'frequency': (widget.freq == "One-Time") ? 'One-Time' : '$sendFreq',
      'v': v,
    };

    Response res = await post(
        Uri.parse("https://api.dailymoo.in/app/update-subscription"),
        body: queryParams);
    Map<String, dynamic> _resMap = await json.decode(res.body);
    if (_resMap['ResponseCode'] == 200) {
      setState(() {
        // _buttonController.success();
        isClicked = !isClicked;
      });
      subDialog();
    } else {
      setState(() {
        // _buttonController.error();
      });
    }
  }

  @override
  void initState() {
    _controller = AnimationController(vsync: this);
    super.initState();
    quantity = widget.quantity;
    icon = widget.icon;
    getAccessToken();
    _currentCount = widget.quantity;
    isOneTime = false;
    deleteItem = false;
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  getAccessToken() async {
    SharedPreferences _shared = await SharedPreferences.getInstance();
    accessToken = _shared.getString('at') ?? '';
    //print(accessToken);
  }

  Future<Widget?> confirmDialog() {
    //double width = MediaQuery.of(context).size.width;
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return Dialog(
          // shape: RoundedRectangleBorder(
          //   borderRadius: BorderRadius.circular(
          //     10,
          //   ),
          // ),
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
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        // shape: RoundedRectangleBorder(
                        //   borderRadius: BorderRadius.circular(30),
                        //   side: BorderSide(
                        //     color: Colors.grey,
                        //     width: 1,
                        //     style: BorderStyle.solid,
                        //   ),
                        // ),
                        minimumSize: Size(100, 40),
                        padding: EdgeInsets.all(
                            0), // You can adjust the padding as needed
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Ink(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          child: Text(
                            "Cancel",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(100, 40),
                        backgroundColor: AppColor.primaryColor,
                        // shape: RoundedRectangleBorder(
                        //   borderRadius: BorderRadius.circular(30),
                        //   side: BorderSide(
                        //     color: Colors.grey,
                        //     width: 1,
                        //     style: BorderStyle.solid,
                        //   ),
                        // ),
                      ),
                      onPressed: () async {
                        await context
                            .read<HomeController>()
                            .deleteVacation(context);
                        Navigator.pop(context);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(
                            8.0), // Adjust padding as needed
                        child: Text(
                          "Okay",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
      // ignore: missing_return
    );
  }

  @override
  Widget build(BuildContext context) {
    void _increment() {
      setState(() {
        _currentCount++;
        quantity = _currentCount;
        if (quantity >= 1) {
          deleteItem = false;
        }
      });
    }

    void _dicrement() {
      if (quantity > 0) {
        setState(() {
          _currentCount--;
          quantity = _currentCount;
          if (quantity < 1) {
            deleteItem = true;
          }
        });
      }
    }

    String freq = widget.freq
        .replaceAll("(", " ")
        .replaceAll(")", " ")
        .split(" ")
        .sublist(1)
        .join(" ");

    return Consumer<HomeController>(builder: (context, homeController, child) {
      return Row(
        children: [
          badges.Badge(
            badgeStyle: badges.BadgeStyle(
              padding: EdgeInsets.all(14),
              badgeColor: Colors.brown,
            ),
            showBadge: isClicked ? false : true,
            badgeContent: Text(
              _currentCount.toString(),
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold),
            ),
            child: InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                if (widget.vacationStatus == "1") {
                  await confirmDialog();
                } else {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    widget.controller.scrollTo(
                        index: widget.index,
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOutCubic);
                  });
                  setState(() {
                    if (isClicked == false) isClicked = !isClicked;
                  });
                }
              },
              child: Stack(
                children: [
                  AnimatedContainer(
                    //margin: EdgeInsets.only(right: 20),
                    padding: const EdgeInsets.fromLTRB(10, 4, 0, 4),
                    duration: const Duration(milliseconds: 200),
                    height: 170,
                    width: isClicked ? 400 : 175,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: AppColor.primaryColor.withOpacity(0.1),
                      ),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(
                          30,
                        ),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade300,
                          //spreadRadius: ScreenUtil().setWidth(2),
                          blurRadius: 7,
                          offset: Offset(6, 6), // changes position of shadow
                        ),
                      ],
                    ),
                    child: isClicked
                        ? Center(
                            child: Column(
                              //crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                (widget.freq == "One-Time")
                                    ? ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          minimumSize: Size(100, 40),
                                          backgroundColor: isOneTime
                                              ? Colors.white
                                              : AppColor.primaryColor,
                                          shape: RoundedRectangleBorder(
                                            side: BorderSide(
                                              color: AppColor.primaryColor,
                                              width: 1,
                                              style: BorderStyle.solid,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            isOneTime = true;
                                            sendFreq = 'One-Time';
                                          });
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.symmetric(
                                              horizontal:
                                                  16), // Adjust padding as needed
                                          child: Text(
                                            "This ${widget.weekday}",
                                            style: TextStyle(
                                              color: isOneTime
                                                  ? AppColor.darkText
                                                  : Colors.white,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      )
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              minimumSize: Size(100, 40),
                                              backgroundColor: isOneTime
                                                  ? Colors.white
                                                  : AppColor.primaryColor,
                                              padding: EdgeInsets.all(0),
                                              shape: RoundedRectangleBorder(
                                                side: BorderSide(
                                                  color: AppColor.primaryColor,
                                                  width: 1,
                                                  style: BorderStyle.solid,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                isOneTime = false;
                                                sendFreq = 'Everytime';
                                              });
                                            },
                                            child: Container(
                                              alignment: Alignment.center,
                                              padding: EdgeInsets.symmetric(
                                                  horizontal:
                                                      16), // Adjust padding as needed
                                              child: Text(
                                                (widget.freq.contains("Every "))
                                                    ? "$freq"
                                                    : "Every ${widget.weekday}",
                                                style: TextStyle(
                                                  color: isOneTime
                                                      ? AppColor.darkText
                                                      : Colors.white,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 6,
                                          ),
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              minimumSize: Size(100, 40),
                                              backgroundColor: isOneTime
                                                  ? AppColor.primaryColor
                                                  : Colors.white,
                                              shape: RoundedRectangleBorder(
                                                side: BorderSide(
                                                  color: AppColor.primaryColor,
                                                  width: 1,
                                                  style: BorderStyle.solid,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                isOneTime = true;
                                                sendFreq = 'One-Time';
                                              });
                                            },
                                            child: Container(
                                              alignment: Alignment.center,
                                              padding: EdgeInsets.symmetric(
                                                  horizontal:
                                                      16), // Adjust padding as needed
                                              child: Text(
                                                "This ${widget.weekday}",
                                                style: TextStyle(
                                                  color: isOneTime
                                                      ? Colors.white
                                                      : AppColor.darkText,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    _createIncrementDicrementButton(
                                        Icons.remove, _dicrement),
                                    Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 10),
                                      child: Container(
                                        child: Text(
                                          _currentCount.toString(),
                                          style: TextStyle(
                                            color: AppColor.darkText,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 18,
                                          ),
                                        ),
                                      ),
                                    ),
                                    _createIncrementDicrementButton(
                                        Icons.add, _increment),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        foregroundColor: AppColor.darkText,
                                        backgroundColor: Colors.white,
                                        minimumSize: Size(100, 40),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          side: BorderSide(
                                            color: AppColor.darkText,
                                            width: 1,
                                            style: BorderStyle.solid,
                                          ),
                                        ),
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          isClicked = !isClicked;
                                          _currentCount = widget.quantity;
                                        });
                                      },
                                      child: Container(
                                        alignment: Alignment.center,
                                        padding: EdgeInsets.symmetric(
                                            horizontal:
                                                16), // Adjust padding as needed
                                        child: Text(
                                          "Cancel",
                                          style: TextStyle(
                                            color: AppColor.darkText,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    // RoundedLoadingButton(
                                    //   elevation: 0,
                                    //   onPressed: () async {
                                    //     if (quantity != widget.quantity) {
                                    //       //updateWeeklySubs();
                                    //       final result = await homeController
                                    //           .updateWeeklySubs(
                                    //               btnController:
                                    //                   _buttonController,
                                    //               context: context,
                                    //               pid: '${widget.id}',
                                    //               quantity: '$_currentCount',
                                    //               day: isOneTime
                                    //                   ? '${widget.weekday}'
                                    //                   : '${widget.day}',
                                    //               sid: '${widget.sid}',
                                    //               frequency: (widget.freq ==
                                    //                       "One-Time")
                                    //                   ? 'One-Time'
                                    //                   : '$sendFreq');
                                    //       if (result) {}
                                    //       setState(() {
                                    //         isClicked = !isClicked;
                                    //       });
                                    //     } else {
                                    //       _buttonController.error();
                                    //       setState(() {
                                    //         isClicked = !isClicked;
                                    //       });
                                    //     }
                                    //   },
                                    //   height: 40,
                                    //   width: 100,
                                    //   color: deleteItem
                                    //       ? Colors.red
                                    //       : AppColor.primaryColor,
                                    //   // padding: EdgeInsets.symmetric(
                                    //   //     vertical: 8),
                                    //   child: Text(
                                    //     deleteItem ? "Delete" : "Okay",
                                    //     style: TextStyle(
                                    //       color: Colors.white,
                                    //       fontSize: 14,
                                    //     ),
                                    //   ),
                                    //   controller: _buttonController,
                                    //   // shape: RoundedRectangleBorder(
                                    //   //   borderRadius: BorderRadius.circular(
                                    //   //     30,
                                    //   //   ),
                                    //   // ),
                                    // ),
                                  ],
                                )
                              ],
                            ),
                          )
                        : Align(
                            alignment: Alignment.center,
                            child: CachedNetworkImage(
                              height: 100,
                              width: 100,
                              imageUrl: (icon == null)
                                  ? AppConstants.DEFAULT_IMAGE
                                  : "${ApiService.ASSETS_API}$icon",
                              placeholder: (context, url) =>
                                  Image.asset("assets/icons/placeholder.png"),
                              errorWidget: (context, url, error) =>
                                  Icon(Icons.error),
                            ),
                          ),
                  ),
                  (widget.vacationStatus == "1")
                      ? Container(
                          height: 30,
                          width: 180,
                          decoration: BoxDecoration(
                            color:
                                Colors.orangeAccent.shade100.withOpacity(0.2),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(
                                30,
                              ),
                              topRight: Radius.circular(
                                30,
                              ),
                            ),
                          ),
                          child: Text(
                            "Vacation",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.orange,
                              fontSize: 15,
                            ),
                          ),
                        )
                      : (widget.freq == "One-Time" && !isClicked)
                          ? Container(
                              height: 30,
                              width: 180,
                              decoration: BoxDecoration(
                                color: AppColor.primaryColor.withOpacity(0.2),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(
                                    30,
                                  ),
                                  topRight: Radius.circular(
                                    30,
                                  ),
                                ),
                              ),
                              child: Text(
                                "${widget.freq}",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColor.darkText,
                                  fontSize: 15,
                                ),
                              ),
                            )
                          : Container(
                              height: 30,
                              width: 180,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(
                                    30,
                                  ),
                                  topRight: Radius.circular(
                                    30,
                                  ),
                                ),
                              ),
                            ),
                ],
              ),
            ),
          ),
          SizedBox(
            width: 20,
          )
        ],
      );
    });
  }

  Future<Widget?> subDialog() {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              30,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                "assets/lottie/successful.json",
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
              SizedBox(
                height: 10,
              ),
              Text(
                "Subscription updated!",
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 10,
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(80, 40),
                  backgroundColor: AppColor.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(
                      horizontal: 16), // Adjust padding as needed
                  child: Text(
                    "Okay",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _createIncrementDicrementButton(
      IconData icon, VoidCallback onPressed) {
    return RawMaterialButton(
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      onPressed: onPressed,
      elevation: 4.0,
      fillColor: AppColor.primaryColor,
      child: Icon(
        icon,
        color: Colors.white,
        size: 26,
      ),
      shape: CircleBorder(),
    );
  }
}
