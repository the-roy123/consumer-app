import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/presentation/features/profileoffer/ui/offers_screen.dart';
import 'package:dailymoo/src/presentation/shared/dm_scaffold.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class PaymentStatusData extends InheritedWidget {
  PaymentStatusData({
    required this.status,
    required this.orderId,
    required this.message,
    required this.wonScratchCard,
    required this.success,
    required this.doj,
    required Widget child,
  }) : super(child: child);

  final String status;
  final String orderId;
  final String message;
  final bool wonScratchCard;
  final bool success;
  final String doj;

  final Map<String, String> statusMap = {
    AppConstants.STATUS_SUCCESSFUL: 'Added Successfully',
    AppConstants.STATUS_FAILED: 'Payment Failed',
    AppConstants.STATUS_CHECKSUM_FAILED: 'Payment Failed',
    AppConstants.STATUS_PENDING: 'Payment Pending',
  };

  static PaymentStatusData of(BuildContext context) {
    final PaymentStatusData? statusData =
        context.dependOnInheritedWidgetOfExactType<PaymentStatusData>();
    assert(statusData != null, '''
    No PaymnetStatusData found in context.
    Ensure that you have wrapped your widget with PaymentStatusData''');
    return statusData!;
  }

  @override
  bool updateShouldNotify(PaymentStatusData oldWidget) => false;
}

class PaymentStatusScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DMScaffold(
      child: SafeArea(
        child: Stack(
          children: [
            ListView(
              children: const [
                PageHeader(
                  header: 'Status',
                  shouldPop: true,
                ),
                Status(),
                SizedBox(height: 50),
                Details(),
                SizedBox(height: 50),
                ScratchCardOrCloseIcon(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ScratchCardOrCloseIcon extends StatelessWidget {
  const ScratchCardOrCloseIcon({Key? key}) : super(key: key);
  final List<String> scratchCard = const [
    "assets/scratchcard/scratch_1.png",
    "assets/scratchcard/scratch_2.png",
    "assets/scratchcard/scratch_3.png",
  ];
  @override
  Widget build(BuildContext context) {
    final statusData = PaymentStatusData.of(context);
    if (statusData.success && statusData.wonScratchCard) {
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => OffersScreen(
                doj: statusData.doj,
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
}

class Details extends StatelessWidget {
  const Details({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final statusData = PaymentStatusData.of(context);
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
                  statusData.orderId,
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
                  statusData.message,
                ),
              ]),
            ],
          ),
        ],
      ),
    );
  }
}

class Status extends StatefulWidget {
  const Status({Key? key}) : super(key: key);

  @override
  _StatusState createState() => _StatusState();
}

class _StatusState extends State<Status> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  final Map<String, String> assetsMap = {
    AppConstants.STATUS_SUCCESSFUL: 'assets/lottie/successful.json',
    AppConstants.STATUS_PENDING: 'assets/lottie/pending.json',
    AppConstants.STATUS_FAILED: 'assets/lottie/failed.json',
    AppConstants.STATUS_CHECKSUM_FAILED: 'assets/lottie/failed.json',
  };

  @override
  Widget build(BuildContext context) {
    final statusData = PaymentStatusData.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Lottie.asset(assetsMap[statusData.status]!,
            height: 150,
            width: 150,
            controller: _controller, onLoaded: (composition) {
          _controller
            ..duration = composition.duration
            ..forward();
        }),
        Text(
          statusData.statusMap[statusData.status]!,
          style: TextStyle(
            color: statusData.success ? AppColor.darkText : Colors.redAccent,
            fontSize: 22,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
