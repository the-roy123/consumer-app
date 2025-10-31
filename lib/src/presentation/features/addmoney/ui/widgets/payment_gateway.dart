import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/addmoney/controller/addmoney.dart';
import 'package:flutter/material.dart';

class PaymentGateways extends StatefulWidget {
  const PaymentGateways(
    this.controller, {
    Key? key,
  }) : super(key: key);

  final AddMoneyController controller;

  @override
  State<PaymentGateways> createState() => _PaymentGatewaysState();
}

class _PaymentGatewaysState extends State<PaymentGateways> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadWalletData();
    });
  }

  Future<void> _loadWalletData() async {
    try {
      await widget.controller.fetchWalletData();
      print('Wallet data loaded');
      print('Active Gateways: ${widget.controller.wallet.activeGateway}');
      print('Gateway Length: ${widget.controller.activeGatewaysLength}');
      print('Gateway Length: ${widget.controller.cid}');
    } catch (e) {
      print('Error loading wallet data: $e');
    }
  }

  Widget build(BuildContext context) {
    if (widget.controller.wallet.activeGateway!.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    print(widget.controller.wallet.activeGateway);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Text(
              "Payment Methods",
              style: TextStyle(
                  color: Colors.black54,
                  fontWeight: FontWeight.bold,
                  fontSize: 14),
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const ClampingScrollPhysics(),
            itemCount: widget.controller.activeGatewaysLength ?? 0,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(top: 10),
                child: GestureDetector(
                  onTap: () {
                    print('Selected payment gateway index: $index');
                    widget.controller.setSelectedGateway(index);
                  },
                  child: Container(
                    height: 80,
                    width: MediaQuery.of(context).size.width,
                    margin: EdgeInsets.zero,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                          color: widget.controller.isGatewaySelected(index)
                              ? Colors.grey.shade100
                              : Colors.transparent),
                      boxShadow: [
                        BoxShadow(
                          offset: const Offset(0, 0),
                          blurRadius: 5,
                          color: widget.controller.isGatewaySelected(index)
                              ? AppColor.testColor.withOpacity(0.6)
                              : Colors.grey.withOpacity(0.15),
                        )
                      ],
                      borderRadius: const BorderRadius.all(
                        Radius.circular(5.0),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            child: const CircleAvatar(
                              radius: 5,
                              backgroundColor: Colors.white,
                            ),
                            radius: 10,
                            backgroundColor:
                                widget.controller.isGatewaySelected(index)
                                    ? AppColor.primaryColor
                                    : Colors.grey.shade300,
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Flexible(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AutoSizeText(
                                  "${widget.controller.wallet.gatewayDesc![index]}",
                                  style: const TextStyle(
                                    color: Colors.black54,
                                    fontSize: 12,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    const AutoSizeText(
                                      "Pay using ",
                                      style: TextStyle(
                                          color: Colors.black54, fontSize: 10),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                    Image.network(
                                      widget.controller.wallet.logo![index]!,
                                      height: 16,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
