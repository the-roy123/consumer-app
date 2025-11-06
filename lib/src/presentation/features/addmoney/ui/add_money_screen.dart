import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_events.dart';
import 'package:dailymoo/src/core/appeventhandler.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/coupons.dart';
import 'package:dailymoo/src/infrastructure/models/profile/wallet_balance.dart';
import 'package:dailymoo/src/infrastructure/repositories/wallet.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/features/addmoney/controller/addmoney.dart';
import 'package:dailymoo/src/presentation/features/addmoney/ui/widgets/amount_chips.dart';
import 'package:dailymoo/src/presentation/features/addmoney/ui/widgets/payment_gateway.dart';
import 'package:dailymoo/src/presentation/features/address/ui/address_screen.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/views/address_page.dart';
import 'package:dailymoo/src/presentation/features/wallet/ui/coupon_sheet.dart';
import 'package:dailymoo/src/presentation/shared/dm_scaffold.dart';
import 'package:dailymoo/src/presentation/shared/offers_carousel.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:dailymoo/src/presentation/shared/routeaware.dart';
import 'package:dough/dough.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:provider/provider.dart';

class AddMoneyScreen extends StatefulWidget {
  final WalletBalance wallet;

  const AddMoneyScreen({Key? key, required this.wallet}) : super(key: key);
  @override
  _AddMoneyScreenState createState() => _AddMoneyScreenState();
}

class _AddMoneyScreenState extends State<AddMoneyScreen>
    with RouteAwareAnalytics {
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();
  TextEditingController couponController = TextEditingController();
  final ValueNotifier<bool> _isLoading = ValueNotifier<bool>(false);
  int topUpAmount = 0;
  bool isDisabled = true;
  String couponMessage = '';
  String appliedCoupon = '';
  String couponValidity = '';
  Coupons coup = Coupons();
  bool isLower = false;
  bool coupApplied = false;
  int selected = 10;
  final addMoneyFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    print(widget.wallet);
    Future.delayed(Duration.zero, () async {
      context.read<AddMoneyController>().initialise(
        cid: widget.wallet.cid!,
        oid: '',
        mid: widget.wallet.paytmMid!,
        wallet: widget.wallet,
      );
      await context.read<WalletImplementation>().getWallet();
    });
    context.read<AddMoneyController>().textFieldController.clear();
  }

  String? validatecoupon(String value) {
    if (!value.isNotEmpty) {
      return "Enter valid coupon!";
    }
    return null;
  }

  @override
  AnalyticsRoute get route => AnalyticsRoute.wallet;

  showCouponSheet(String amount) {
    return showModalBottomSheet(
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      context: context,
      builder: (BuildContext context) {
        return CouponSheet(amount: amount);
      },
    );
  }

  Future<bool> onBackPressed() {
    Navigator.of(context).pop("Nope");
    return Future.value(true);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onBackPressed,
      child: DMScaffold(
        child: SafeArea(
          child: Consumer<AddMoneyController>(
            builder: (_, controller, __) {
              return NotificationListener<OverscrollIndicatorNotification>(
                onNotification: (overscroll) {
                  overscroll.disallowIndicator();
                  return true;
                },
                child: Stack(
                  children: [
                    SafeArea(
                      child: ListView(
                        children: [
                          const PageHeader(
                            header: 'Money',
                            subHeader: 'add',
                            shouldPop: true,
                          ),
                          OffersCarousel(
                            offers: controller.offers.offers!
                                .where((o) => o!.type!.contains("payment"))
                                .toList(),
                          ),
                          AmountChips(
                            selectedIndex: selected,
                            walletBalance: widget.wallet,
                            onPressed: (int index) {
                              setState(() => selected = index);
                              controller.setTopUpAmount(
                                controller.wallet.chip![index]!,
                              );
                              controller.textFieldController.text = controller
                                  .topUpAmount
                                  .toString();
                            },
                          ),
                          PaymentGateways(controller),
                          SizedBox(
                            height: MediaQuery.of(context).size.height / 3,
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: totalCard(controller),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget totalCard(AddMoneyController controller) {
    return SizedBox(
      height: 150,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, -15),
              blurRadius: 20,
              color: Colors.grey.withOpacity(0.15),
            ),
          ],
        ),
        child: KeyboardActions(
          config: KeyboardActionsConfig(
            keyboardActionsPlatform: KeyboardActionsPlatform.IOS,
            keyboardBarColor: Colors.grey[200],
            nextFocus: false,
            actions: [
              KeyboardActionsItem(
                focusNode: addMoneyFocusNode,
                toolbarButtons: [
                  (node) {
                    return TextButton(
                      onPressed: () => node.unfocus(),
                      child: Text(
                        "DONE",
                        style: TextStyle(color: Colors.black),
                      ),
                    );
                  },
                ],
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Flexible(
                      child: Icon(
                        Icons.currency_rupee,
                        color: AppColor.primaryColor,
                        size: 25,
                      ),
                    ),
                    Flexible(
                      flex: 4,
                      fit: FlexFit.tight,
                      child: TextField(
                        controller: controller.textFieldController,
                        focusNode: addMoneyFocusNode,
                        cursorColor: AppColor.primaryColor,
                        textInputAction: TextInputAction.done,
                        style: const TextStyle(
                          color: AppColor.primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                        decoration: InputDecoration(
                          hintText: "Enter Amount",
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          disabledBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.grey,
                              width: 1.0,
                            ),
                          ),
                          enabledBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: AppColor.secondaryColor,
                              width: 1.0,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                          ),
                        ),
                        keyboardType: const TextInputType.numberWithOptions(),
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        onChanged: (value) {
                          if (value.isEmpty) {
                            controller.setTopUpAmount(0);
                          } else {
                            controller.setTopUpAmount(int.parse(value));
                          }
                          setState(() {
                            // textFieldController.text = value;
                            final amount = controller.textFieldController.text;
                            topUpAmount = amount.isEmpty
                                ? 0
                                : int.parse(
                                    controller.textFieldController.text,
                                  );
                            if (coup.status == "valid") {
                              AppEventHandler.sendEvent(
                                eventName: AppEvents.COUPON_SUCCESS,
                                eventValue: {
                                  "Coupon": controller.couponController.text,
                                  "details": coup.toJson(),
                                },
                              );
                              if (topUpAmount >=
                                  int.parse(
                                    (coup.minimumAmount!.isEmpty
                                        ? coup.minimumAmount!
                                        : "0"),
                                  )) {
                                isLower = false;
                              } else {
                                isLower = true;
                              }
                            }
                          });
                        },
                      ),
                    ),
                    const Spacer(),
                    Visibility(
                      visible: widget.wallet.activateCoupon == "1",
                      child: Flexible(
                        flex: 2,
                        child: GestureDetector(
                          onTap: () {
                            // print("Tap");
                            // if (!coupApplied) {
                            if (controller
                                .textFieldController
                                .text
                                .isNotEmpty) {
                              return showCouponSheet(
                                controller.textFieldController.text,
                              ).then((c) {
                                coup = c as Coupons;
                                couponValidity = coup.status ?? "invalid";
                                if (couponValidity == "valid") {
                                  setState(() {
                                    couponMessage = coup.msg!;
                                    appliedCoupon = coup.coupon!;
                                  });
                                } else {
                                  setState(() {
                                    coup = Coupons();
                                  });
                                }
                              });
                            } else {
                              Fluttertoast.showToast(msg: "Enter amount");
                            }
                          },
                          child: const Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              "Apply coupon",
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  color: AppColor.primaryColor,
                  height: 1,
                  width: double.infinity,
                ),
                const SizedBox(height: 16),
                (couponValidity == "valid")
                    ? (isLower)
                          ? Text(
                              "${coup.minMsg}",
                              style: const TextStyle(
                                color: Colors.redAccent,
                                fontSize: 12,
                              ),
                            )
                          : Text(
                              "$couponMessage",
                              style: const TextStyle(
                                color: AppColor.primaryColor,
                                fontSize: 12,
                              ),
                            )
                    : const Center(),
                Visibility(
                  visible: couponValidity == 'valid',
                  child: const SizedBox(height: 16),
                ),
                _addMoneyButton(context, controller),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _addMoneyButton(BuildContext context, AddMoneyController controller) {
    return PressableDough(
      child: ValueListenableBuilder<bool>(
        valueListenable: _isLoading,
        builder: (context, isLoading, _) {
          return ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.primaryColor,
              minimumSize: Size(400, 60),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              disabledBackgroundColor: AppColor.primaryColor,
              disabledForegroundColor: Colors.white,
            ),
            onPressed: isLoading
                ? null
                : () async {
                    if (controller.textFieldController.text.isNotEmpty) {
                      _isLoading.value = true;
                      controller.setTopUpAmount(
                        int.parse(controller.textFieldController.text),
                      );

                      final _serviceResult = await controller
                          .getServiceStatus();
                      print('ServiceResult $_serviceResult');
                      if (_serviceResult == 1) {
                        controller.showToast(
                          "Please add an address to continue",
                          duration: 4,
                        );
                        _isLoading.value = false;
                        Future.delayed(Duration(seconds: 2), () {
                          Get.to(AddressPage());
                        });
                      } else if (_serviceResult == 2) {
                        controller.showToast(
                          "No serviceable address found. Please add a serviceable address to continue",
                          duration: 4,
                        );
                        _isLoading.value = false;
                        Future.delayed(const Duration(seconds: 2), () {
                          Get.to(AddressPage());
                        });
                      } else if (_serviceResult == 0) {
                        controller.showToast(
                          "Seems No address Added, Please add an address to continue",
                          duration: 4,
                        );
                        _isLoading.value = false;
                        Future.delayed(const Duration(seconds: 2), () {
                          Get.to(AddressPage());
                        });
                      } else {
                        if (((controller.wallet.activeGateway?.length ?? 0) >
                                0) &&
                            _serviceResult == 3) {
                          if (controller.topUpAmount != 0) {
                            print('ciddata: ${controller.cid}');
                            var oid =
                                'WT-${controller.cid}-${(int.parse(DateTime.now().millisecondsSinceEpoch.toString()) ~/ 1000).toInt()}';
                            print('ciddata: ${controller.cid}');
                            AppEventHandler.sendEvent(
                              eventName: AppEvents.ADDMONEY_INITITATED,
                              eventValue: {
                                "amount": "${controller.topUpAmount.round()}",
                                "gateway": "$controller.selectedGateway",
                                "coupon": "${couponController.text}",
                              },
                            );
                            final gateway = controller.selectedGateway;
                            switch (gateway) {
                              case 'cashfree':
                              case 'upi':
                                await controller.cashFreePay(oid);
                                break;
                              // case 'paytm':
                              //   await controller.paytmPay(oid);
                              //   break;
                              case 'razorpay':
                                await controller.paywithRazorpay(oid);
                                break;
                              case 'easebuzz':
                                await controller.paywithEasebuzz(oid);
                                break;
                              default:
                                break;
                            }
                            _isLoading.value = false;
                          } else {
                            Fluttertoast.showToast(msg: "Enter Amount");
                            controller.buttonController.reset();
                          }
                        } else {
                          Fluttertoast.showToast(
                            msg:
                                "We're facing problems with payments. Please try again later.",
                          );
                          controller.buttonController.reset();
                        }
                      }
                    } else {
                      controller.showToast("Enter amount");
                      controller.buttonController.reset();
                    }
                  },
            child: isLoading
                ? SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : const Text(
                    "ADD TO WALLET",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
          );
        },
      ),
    );
  }
}
