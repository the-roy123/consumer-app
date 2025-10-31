import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/dummy_provider.dart';
import 'package:dailymoo/src/presentation/features/profileoffer/controller/profileoffer.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

import 'scratch_dialog.dart';

class ScrachGrid extends StatelessWidget {
  final ProfileOfferController controller;
  const ScrachGrid({Key? key, required this.controller}) : super(key: key);

  Widget _customCards(
      BuildContext context, int index, String scratchCard, String icons) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            opaque: false,
            fullscreenDialog: true,
            pageBuilder: (BuildContext context, _, __) => ScratchDialog(
              tag: "$index",
              offer: controller.scratchCard[index].amount!,
              scratchCard: scratchCard,
              id: controller.scratchCard[index].id!,
              dupScratchCard: controller.scratchCard,
              index: index,
              icons: icons,
            ),
          ),
        ).then((value) {
          if (value != null) {
            controller.updateScrachCard(value);
          }
        });
      },
      child: Hero(
        tag: "$index",
        child: Container(
          decoration: BoxDecoration(
            color: AppColor.darkBack,
            border: Border.all(
              color: AppColor.primaryColor.withOpacity(0.1),
            ),
            borderRadius: BorderRadius.all(
              Radius.circular(
                15,
              ),
            ),
            image: DecorationImage(
              image: AssetImage(scratchCard),
            ),
          ),
        ),
      ),
    );
  }

  Widget _scratchedCard(BuildContext context, String amount, String icon) {
    return Container(
        decoration: BoxDecoration(
          color: AppColor.backgroudColor,
          border: Border.all(
            color: Colors.grey.withOpacity(0.2),
          ),
          borderRadius: BorderRadius.all(
            Radius.circular(
              15,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 2.0,
              blurRadius: 5.0,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              icon,
              height: (context.screenWidth > 600) ? 150 : 44,
              width: (context.screenWidth > 600) ? 150 : 44,
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.currency_rupee,
                  size: 20, // You can adjust the size if needed
                  color: AppColor.primaryColor,
                ),
                SizedBox(
                    width:
                        4), // Adds a little space between the icon and the text
                Text(
                  "$amount",
                  style: TextStyle(
                    color: AppColor.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ],
        ));
  }

  @override
  Widget build(BuildContext context) {
    return controller.scratchCard.isNotEmpty
        ? GridView.count(
            padding: EdgeInsets.symmetric(horizontal: 50, vertical: 16),
            shrinkWrap: true,
            crossAxisCount: 2,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            controller: new ScrollController(keepScrollOffset: false),
            children: List.generate(
              controller.scratchCard.length,
              (index) {
                return (controller.scratchCard[index].status == '0')
                    ? _customCards(context, index, scratchCard[index % 3],
                        scratchIcons[index % 3])
                    : _scratchedCard(
                        context,
                        controller.scratchCard[index].amount!,
                        scratchIcons[index % 3]);
              },
            ),
          )
        : SizedBox(
            height: MediaQuery.of(context).size.height / 3,
            width: double.infinity,
            child: Center(
              child: Text(
                "Add money to get scratch cards!",
                style: TextStyle(
                  color: AppColor.primaryColor,
                  fontSize: 18,
                ),
              ),
            ),
          );
  }
}
