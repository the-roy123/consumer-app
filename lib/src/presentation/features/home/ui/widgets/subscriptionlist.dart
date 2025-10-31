import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';

import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:get/get.dart';

import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/infrastructure/models/weekly_subscription.dart';
import 'package:dailymoo/src/presentation/features/home/controller/home.dart';
import 'package:dailymoo/src/presentation/shared/badged_card.dart';

class SubScriptionList extends StatelessWidget {
  final HomeController controller;
  final int i;
  final List<WeekDay?> dayList;
  const SubScriptionList({
    Key? key,
    required this.controller,
    required this.i,
    required this.dayList,
  }) : super(key: key);

  Widget _headers(String name, DateTime date) {
    DateFormat formatter = DateFormat('dd MMMM');
    String formatted = formatter.format(date);
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Row(
        children: [
          AutoSizeText(
            name,
            maxLines: 1,
            style: TextStyle(
              color: AppColor.primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          AutoSizeText(
            "  $formatted",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
          SizedBox(
            width: 20,
          ),
          Expanded(
            child: Container(
              color: AppColor.primaryColor,
              height: 1,
              width: double.infinity,
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyCard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.off(GlobalNavBar(index: 1, cIndex: 0));
      },
      child: Container(
        margin: EdgeInsets.symmetric(
          vertical: 5,
        ),
        height: 175,
        width: 175,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: AppColor.primaryColor.withOpacity(0.1),
          ),
          borderRadius: BorderRadius.all(
            Radius.circular(
              30,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 7,
              offset: Offset(6, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add,
              size: 100,
              color: AppColor.primaryColor,
            ),
            AutoSizeText(
              "Add",
              maxLines: 1,
              style: TextStyle(
                color: AppColor.darkText,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ItemScrollController itemScrollController = ItemScrollController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _headers(
          DateFormat('EEEE').format(controller.dates[i]),
          controller.dates[i],
        ),
        if (dayList.length > 0)
          Container(
            height: 175,
            child: ScrollablePositionedList.builder(
              itemScrollController: itemScrollController,
              physics: BouncingScrollPhysics(),
              //shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: dayList.length,
              itemBuilder: (BuildContext context, int index) {
                Product p = Product();
                controller.productMap.forEach((k, v) {
                  if (k == dayList[index]!.id) {
                    p = v;
                  }
                });
                return Row(
                  children: [
                    BadgedCard(
                      icon: p.icon ?? "logo/dm-logo-50px.png",
                      quantity: int.parse(dayList[index]!.qty!),
                      id: dayList[index]!.id!,
                      index: index,
                      dayList: dayList,
                      name: p.category ?? "",
                      sid: dayList[index]!.sid!,
                      day: DateFormat('EEE')
                          .format(controller.dates[i])
                          .toLowerCase(),
                      controller: itemScrollController,
                      freq: dayList[index]!.frequency!,
                      weekday: DateFormat('EEEE').format(controller.dates[i]),
                      vacationStatus: dayList[index]?.vacationStatus ?? "0",
                    ),
                    (index == dayList.length - 1)
                        ? _emptyCard(context)
                        : SizedBox(),
                  ],
                );
              },
            ),
          )
        else
          _emptyCard(context),
      ],
    );
  }
}
