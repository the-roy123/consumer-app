import 'dart:async';

import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_events.dart';
import 'package:dailymoo/src/core/appeventhandler.dart';
import 'package:dailymoo/src/infrastructure/models/currentsubmodel.dart';
import 'package:dailymoo/src/presentation/features/currentSubscription/controller/currentsubscription.dart';
import 'package:dailymoo/src/presentation/features/currentSubscription/modifysubscription/ui/modify_screen.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:velocity_x/velocity_x.dart';

class ButtonCard extends StatefulWidget {
  final SubscriptionProduct product;
  final Subscription subscription;
  final CurrentSubscriptionController controller;
  final bool isPaused;
  const ButtonCard({
    required this.product,
    required this.subscription,
    required this.controller,
    required this.isPaused,
  });

  @override
  _ButtonCardState createState() => _ButtonCardState();
}

class _ButtonCardState extends State<ButtonCard> {
  RoundedLoadingButtonController _okayController =
      new RoundedLoadingButtonController();
  RoundedLoadingButtonController _delButtonController =
      new RoundedLoadingButtonController();
  RoundedLoadingButtonController _pauseButtonController =
      new RoundedLoadingButtonController();
  RoundedLoadingButtonController _modifyButtonController =
      new RoundedLoadingButtonController();
  final ValueNotifier<bool> _isLoading = ValueNotifier<bool>(false);
  final ValueNotifier<bool> _isModifyLoading = ValueNotifier<bool>(false);
  Future<Widget?> confirmDialog() {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 10),
              Text(
                "Are you sure you want to delete this subscription?",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      foregroundColor: AppColor.darkText,
                      backgroundColor: Colors.white,
                      minimumSize: Size(100, 40), // Text color
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                        side: BorderSide(
                          color: AppColor.darkText,
                          width: 1,
                          style: BorderStyle.solid,
                        ),
                      ),
                    ),
                    child: Text("Cancel", style: TextStyle(fontSize: 16)),
                  ),
                  SizedBox(width: 10),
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
                                  await widget.controller
                                      .deleteSub(id: widget.subscription.id!)
                                      .then((value) {
                                        if (value) {
                                          Map<String, dynamic> props = {
                                            "pid": widget.controller.product.id,
                                            "pname":
                                                widget.controller.product.name,
                                            "start from": widget
                                                .subscription
                                                .startdate
                                                .toString(),
                                            "quantity": widget
                                                .controller
                                                .product
                                                .package,
                                            'category_id': widget
                                                .controller
                                                .product
                                                .categoryId,
                                          };
                                          AppEventHandler.sendEvent(
                                            eventName: AppEvents
                                                .PRODUCT_SUBSCRIPTION_STOPPED,
                                            eventValue: props,
                                          );
                                          Timer(
                                            Duration(milliseconds: 500),
                                            () async {
                                              Navigator.pop(context, "Success");
                                              Navigator.pop(context, "Success");
                                            },
                                          );
                                        }
                                        _isLoading.value = false;
                                      });
                                },
                          child: isLoading
                              ? SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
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
                  ),
                ],
              ),
            ],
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        (widget.subscription.product!.first.frequency!.contains("One"))
            ? Center()
            : Expanded(
                flex: 1,
                child: GestureDetector(
                  onTap: () {
                    confirmDialog();
                  },
                  child: Container(
                    height: 60,
                    width: 200,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                          color: Colors.grey.shade300,
                          blurRadius: 1,
                          offset: Offset(0, 3),
                        ),
                      ],
                      borderRadius: BorderRadius.all(Radius.circular(30)),
                    ),
                    child: Center(child: Icon(Icons.delete, color: Colors.red)),
                  ),
                ),
              ),
        SizedBox(width: 15),
        Expanded(
          flex: 2,
          child: RoundedLoadingButton(
            controller: _pauseButtonController,
            height: 60,
            width: 200,
            onPressed: () async {
              _pauseButtonController.start();
              widget.controller
                  .updateSubStatus(
                    pid: widget.subscription.product!.first.pid!,
                    sid: widget.subscription.id!,
                    isPaused: widget.isPaused,
                  )
                  .then((value) {
                    if (value) {
                      if (!widget.isPaused) {
                        Map<String, dynamic> props = {
                          "pid": widget.controller.product.id,
                          "pname": widget.controller.product.name,
                          "start from": widget.subscription.startdate
                              .toString(),
                          "quantity": widget.controller.product.package,
                          'category_id': widget.controller.product.categoryId,
                        };
                        AppEventHandler.sendEvent(
                          eventName: AppEvents.PRODUCT_SUBSCRIPTION_PAUSED,
                          eventValue: props,
                        );
                      }
                      _pauseButtonController.success();
                      Timer(Duration(milliseconds: 500), () async {
                        Navigator.pop(context, "Success");
                      });
                    } else {
                      _pauseButtonController.error();
                      Timer(Duration(seconds: 2), () {
                        Navigator.of(context).pop();
                      });
                    }
                  });
            },
            valueColor: AppColor.darkText,
            child: Padding(
              padding: EdgeInsets.only(left: 12.0, right: 12.0),
              child: Text(
                widget.isPaused
                    ? "Resume"
                    : (widget.subscription.product!.first.frequency!.contains(
                        "One",
                      ))
                    ? "Cancel"
                    : "Pause",
                style: TextStyle(fontSize: 18, color: AppColor.darkText),
              ),
            ),
            color: Colors.grey.shade300,
          ),
        ),
        SizedBox(width: 15),
        (widget.subscription.product!.first.frequency!.contains("One"))
            ? Center()
            : Expanded(
                flex: 2,
                child:
                    // RoundedLoadingButton(
                    //   controller: _modifyButtonController,
                    //   height: 60,
                    //   color: AppColor.primaryColor,
                    //   width: 200,
                    //   valueColor: Colors.white,
                    //   onPressed: () async {
                    //     if (widget.isPaused == false) {
                    //       _modifyButtonController.start();
                    //       // FirebaseAnalytics()
                    //       //     .logEvent(name: "ModifySubscriptionClick");
                    //       widget.controller
                    //           .getSubDetails(
                    //               pid: widget.controller.product.id,
                    //               sid: widget.subscription.id)
                    //           .then((value) {
                    //         if (!widget
                    //             .controller.modifySubscription.id.isEmptyOrNull) {
                    //           Navigator.of(context).push(
                    //             MaterialPageRoute(
                    //               builder: (context) => ModifySubScreen(
                    //                 product: widget.controller.product,
                    //                 pid: "${widget.controller.product.id}",
                    //                 sid: "${widget.subscription.id}",
                    //                 subscription:
                    //                     widget.controller.modifySubscription,
                    //                 isModifying: true,
                    //               ),
                    //             ),
                    //           );
                    //         }
                    //       });
                    //       _modifyButtonController.reset();
                    //     } else {
                    //       _modifyButtonController.reset();
                    //       Fluttertoast.showToast(msg: "Resume first to modify");
                    //     }
                    //   },
                    //   child: Text(
                    //     "Modify",
                    //     style: TextStyle(
                    //       fontSize: 18,
                    //       color: Colors.white,
                    //     ),
                    //   ),
                    // ),
                    ValueListenableBuilder<bool>(
                      valueListenable: _isModifyLoading,
                      builder: (context, isLoading, _) {
                        return SizedBox(
                          height: 60,
                          width: 200,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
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
                                    if (widget.isPaused == false) {
                                      _isModifyLoading.value = true;

                                      await widget.controller
                                          .getSubDetails(
                                            pid: widget.controller.product.id,
                                            sid: widget.subscription.id,
                                          )
                                          .then((value) {
                                            if (!widget
                                                .controller
                                                .modifySubscription
                                                .id
                                                .isEmptyOrNull) {
                                              Navigator.of(context).push(
                                                MaterialPageRoute(
                                                  builder: (context) => ModifySubScreen(
                                                    product: widget
                                                        .controller
                                                        .product,
                                                    pid:
                                                        "${widget.controller.product.id}",
                                                    sid:
                                                        "${widget.subscription.id}",
                                                    subscription: widget
                                                        .controller
                                                        .modifySubscription,
                                                    isModifying: true,
                                                  ),
                                                ),
                                              );
                                            }
                                          });
                                      _isModifyLoading.value = false;
                                    } else {
                                      Fluttertoast.showToast(
                                        msg: "Resume first to modify",
                                      );
                                    }
                                  },
                            child: isLoading
                                ? SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.white,
                                      ),
                                    ),
                                  )
                                : Text(
                                    "Modify",
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.white,
                                    ),
                                  ),
                          ),
                        );
                      },
                    ),
              ),
      ],
    );
  }
}
