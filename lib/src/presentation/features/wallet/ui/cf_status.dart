import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/dummy_provider.dart';
import 'package:dailymoo/src/infrastructure/models/transaction_status.dart';
import 'package:dailymoo/src/presentation/features/profileoffer/ui/offers_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

class CashfreeStatus extends StatefulWidget {
  final CfResultStatus result;

  const CashfreeStatus({Key? key, required this.result}) : super(key: key);

  @override
  _CashfreeStatusState createState() => _CashfreeStatusState();
}

class _CashfreeStatusState extends State<CashfreeStatus>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  String status = "";
  DateTime date = DateTime(0);
  DateTime time = DateTime(0);
  DateFormat dateFormatter = DateFormat('EEEE dd-MM-yyyy');
  DateFormat timeFormatter = DateFormat('hh:mm');
  late ConfettiController _controllerBottomCenter;
  //SidekickController _sideController;
  bool isShowing = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this);
    if (widget.result.txTime != null && widget.result.txTime != "") {
      date = DateTime.parse(widget.result.txTime!);
    }
    _controllerBottomCenter =
        ConfettiController(duration: const Duration(seconds: 1));
    _controllerBottomCenter.play();
    // _sideController =
    //     SidekickController(vsync: this, duration: Duration(milliseconds: 200));

    if (widget.result.txStatus != null && widget.result.txStatus == "SUCCESS") {
      Future.delayed(Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            isShowing = true;
          });
        }
        //_sideController.moveToTarget(context);
      }).then((v) {
        Future.delayed(Duration(seconds: 2), () {
          //_sideController.moveToSource(context);
        });
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _controllerBottomCenter.dispose();
    //_sideController.dispose();
    super.dispose();
  }

  Map<String, List<String>> statusMap = {
    "SUCCESS": ["assets/lottie/successful.json", "Added Successfully"],
    "CANCELLED": ["assets/lottie/failed.json", "Payment Cancelled"],
    "FAILED": ["assets/lottie/failed.json", "Payment Failed"],
    "FLAGGED": ["assets/lottie/failed.json", "Payment Flagged"],
    "PENDING": ["assets/lottie/pending.json", "Transaction Pending"]
  };

  Future<bool> onBackPressed() {
    if (widget.result.txStatus != null &&
        widget.result.txStatus == "STATUS_SUCCESSFUL") {
      Navigator.of(context).pop("Success");
      return Future.value(true);
    } else {
      Navigator.of(context).pop("Nope");
      return Future.value(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onBackPressed,
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/background_image.png"),
              fit: BoxFit.fill,
            ),
          ),
          child: SafeArea(
            child: Stack(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _titleText(context),
                    _status(),
                    (widget.result.orderId != null)
                        ? (widget.result.txStatus == "SUCCESS")
                            ? _successDetails()
                            : _unsuccessDetail()
                        : SizedBox(),
                    SizedBox(
                      height: 20,
                    ),
                    _scratchCard(widget.result.txStatus,
                        widget.result.wonScratchCard, widget.result.doj),
                    SizedBox(
                      height: 100,
                    )
                  ],
                ),
                // ((widget.result.txStatus ?? "FAILED") == "SUCCESS")
                //     ? Align(
                //         alignment: Alignment.center,
                //         child: isShowing ? _targetCard() : SizedBox(),
                //       )
                //     : Center(),
                ((widget.result.txStatus ?? "FAILED") == "SUCCESS")
                    ? _confetti()
                    : Center(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget _targetCard() {
  //   //TODO sidekick
  //   return Container(
  //     height: 300,
  //     width: 300,
  //     decoration: BoxDecoration(
  //       color: AppColor.darkBack,
  //       border: Border.all(
  //         color: AppColor.primaryColor.withOpacity(0.1),
  //       ),
  //       borderRadius: BorderRadius.all(
  //         Radius.circular(
  //           5,
  //         ),
  //       ),
  //       image: DecorationImage(
  //         image: AssetImage(scratchCard[0]),
  //       ),
  //     ),
  //   );
  // }

  Widget _scratchCard(String? txStatus, bool? wonScratchCard, String? doj) {
    if (txStatus == "SUCCESS" && (wonScratchCard != null && wonScratchCard)) {
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => OffersScreen(
                doj: doj != null ? doj : '',
              ),
            ),
          );
        },
        child: Container(
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(scratchCard[0]),
            ),
          ),
        ),
      );
    } else {
      return MaterialButton(
        color: Colors.grey.shade200,
        shape: const CircleBorder(),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Icon(
            Icons.close,
            color: Colors.grey.shade600,
            size: 30,
          ),
        ),
        onPressed: () async {
          Navigator.of(context).pop("Nope");
          //  Navigator.push(
          //     context,
          //     MaterialPageRoute(
          //         builder: (context) => WalletScreen(cid: widget.cid))));
        },
      );
    }
  }

  Widget _confetti() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: ConfettiWidget(
        confettiController: _controllerBottomCenter,
        blastDirectionality: BlastDirectionality.explosive,
        blastDirection: -pi / 2,
        emissionFrequency: 0.5,
        numberOfParticles: 3,
        gravity: 0.1,
        maxBlastForce: 50,
        minBlastForce: 30,
      ),
    );
  }

  Widget _titleText(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(
          top: 10,
          left: 10,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(
                Icons.arrow_back_ios,
                color: AppColor.darkText,
              ),
              onPressed: () {
                if (widget.result.txStatus != null &&
                    widget.result.txStatus == "SUCCESS") {
                  Navigator.of(context).pop("Success");
                } else
                  Navigator.of(context).pop("Nope");
              },
            ),
            Text(
              "Status",
              style: TextStyle(
                color: AppColor.darkText,
                fontWeight: FontWeight.bold,
                fontSize: 26,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _status() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Lottie.asset(
          statusMap[widget.result.txStatus]![0].isNotEmpty
              ? statusMap[widget.result.txStatus]![0]
              : "assets/lottie/pending.json",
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
          statusMap[widget.result.txStatus]![1],
          style: TextStyle(
            color: (widget.result.txStatus == "SUCCESS")
                ? AppColor.darkText
                : Colors.redAccent,
            fontSize: 22,
            fontWeight: FontWeight.w500,
          ),
        )
      ],
    );
  }

  Widget _successDetails() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Payment Details',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 20),
          Table(
            children: [
              TableRow(children: [
                const Text(
                  'Order ID',
                  textAlign: TextAlign.center,
                ),
                Text(
                  widget.result.orderId.toString(),
                ),
              ]),
              const TableRow(children: [
                SizedBox(
                  height: 20,
                ),
                SizedBox(
                  height: 20,
                ),
              ]),
              TableRow(children: [
                const Text(
                  'Message',
                  textAlign: TextAlign.center,
                ),
                Text(
                  widget.result.txMsg.toString(),
                ),
              ]),
            ],
          ),
        ],
      ),
    );
  }

  Widget _unsuccessDetail() {
    return Container(
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.grey.shade100, blurRadius: 6, spreadRadius: 6),
        ],
      ),
      height: 150,
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
              "Payment Detail",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
                fontSize: 16,
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    "Order ID",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    "${widget.result.orderId}",
                    softWrap: true,
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    "Message",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    "${widget.result.txMsg}",
                    softWrap: true,
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
