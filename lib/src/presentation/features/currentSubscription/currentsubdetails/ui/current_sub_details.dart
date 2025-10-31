import 'dart:async';

import 'package:dailymoo/src/infrastructure/models/currentsubmodel.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/presentation/features/currentSubscription/controller/currentsubscription.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';

import 'widgets/button.dart';
import 'widgets/details.dart';
import 'widgets/modalTitel.dart';

class CurrentSubscriptionDetails extends StatefulWidget {
  final Subscription? subscription;
  final bool? isPaused;
  final String? frequency;
  final ProductCategory productCategory;

  const CurrentSubscriptionDetails({
    Key? key,
    this.subscription,
    this.isPaused,
    this.frequency,
    required this.productCategory,
  }) : super(key: key);

  @override
  _CurrentSubscriptionDetailsState createState() =>
      _CurrentSubscriptionDetailsState();
}

class _CurrentSubscriptionDetailsState
    extends State<CurrentSubscriptionDetails> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      context.read<CurrentSubscriptionController>().getDataFromHiveBox(
            productCategory: widget.productCategory,
            subscription: widget.subscription,
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 20,
        ),
        child: Consumer<CurrentSubscriptionController>(
          builder: (context, controller, child) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ModalTitel(
                frequency: widget.frequency!,
                subscription: widget.subscription!,
              ),
              Details(
                subscription: widget.subscription!,
                controller: controller,
              ),
              20.heightBox,
              ButtonCard(
                controller: controller,
                isPaused: widget.isPaused!,
                subscription: widget.subscription!,
                product: widget.subscription!.product!.first,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
