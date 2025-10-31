import 'package:dailymoo/src/core/styles.dart';
import 'package:dailymoo/src/presentation/features/home/controller/home.dart';
import 'package:dailymoo/src/presentation/features/home/ui/widgets/subscriptionlist.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';

class WeeklyView extends StatefulWidget {
  const WeeklyView({
    Key? key,
  }) : super(key: key);

  @override
  _WeeklyViewState createState() => _WeeklyViewState();
}

class _WeeklyViewState extends State<WeeklyView> {
  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      context.read<HomeController>().getWeeklyOrders(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_image.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: Scrollbar(
            child: ListView(
              children: [
                PageHeader(
                    subHeader: 'weekly',
                    header: "Subscription",
                    shouldPop: true),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Consumer<HomeController>(
                      builder: (context, controller, child) {
                    return (controller.subscriptionMap.isNotEmpty)
                        ? ListView.builder(
                            itemCount:
                                controller.subscriptionMap.length != 0 ? 7 : 0,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              return (controller
                                          .subscriptionMap[index]?.length !=
                                      null)
                                  ? SubScriptionList(
                                      controller: controller,
                                      dayList:
                                          controller.subscriptionMap[index]!,
                                      i: index,
                                    )
                                  : SizedBox();
                            },
                          )
                        : Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              150.heightBox,
                              Container(
                                height: 200,
                                width: 200,
                                child: Center(
                                  child: Lottie.asset(
                                    "assets/lottie/empty_bag.json",
                                  ),
                                ),
                              ),
                              Text(
                                "No subscriptions",
                                textAlign: TextAlign.center,
                                style: AppTextStyle.body,
                              ),
                              SizedBox(
                                height: 20,
                              )
                            ],
                          );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
