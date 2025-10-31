import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/infrastructure/models/profile/wallet_balance.dart';
import 'package:flutter/material.dart';

class AmountChips extends StatelessWidget {
  const AmountChips({
    Key? key,
    required this.onPressed,
    required this.selectedIndex,
    required this.walletBalance,
  }) : super(key: key);

  final Function(int) onPressed;
  final int selectedIndex;
  final WalletBalance walletBalance;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Text(
              "Recharge Packs",
              style: TextStyle(
                color: Colors.black54,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 5),
            child: GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2.5,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: walletBalance.chip?.length ?? 0,
              itemBuilder: (context, index) {
                final isSelected = selectedIndex == index;
                return ActionChip(
                  backgroundColor:
                      isSelected ? AppColor.primaryColor : Colors.white,
                  shadowColor: Colors.grey.shade200,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(5.0),
                    ),
                    side: BorderSide(width: 1, color: Colors.grey.shade200),
                  ),
                  label: Container(
                    height: 80,
                    width: 300,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.currency_rupee,
                              color: isSelected ? Colors.white : Colors.black54,
                              size: 20,
                            ),
                            Text(
                              "${walletBalance.chip![index]}",
                              style: TextStyle(
                                color:
                                    isSelected ? Colors.white : Colors.black54,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              "${walletBalance.discounts![index]}",
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : AppColor.primaryColor,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  onPressed: () => onPressed(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}