import 'package:flutter/material.dart';

import 'package:dailymoo/src/core/app_color.dart';

class IsCustomized extends StatelessWidget {
  final List<int?> days;
  final List<int?> modify;
  final List<String> weekDays;
  const IsCustomized({
    Key? key,
    required this.days,
    required this.modify,
    required this.weekDays,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: ListView(
        physics: NeverScrollableScrollPhysics(),
        children: [
          SizedBox(
            height: modify.isNotEmpty ? 30 : 40,
          ),
          GridView.count(
            crossAxisCount: weekDays.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: List.generate(
              weekDays.length,
              (index) => Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 5,
                  vertical: 5,
                ),
                // (modify.isNotEmpty) ? modify[index] :
                child: Material(
                  elevation: 2,
                  color:
                      days[index] != 0 ? AppColor.primaryColor : Colors.white,
                  child: Center(
                    child: Text(
                      weekDays[index],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: (days[index] != 0)
                            ? Colors.white
                            : AppColor.primaryColor,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
            ),
          ),
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: weekDays.length,
            physics: NeverScrollableScrollPhysics(),
            children: List.generate(
              weekDays.length,
              (index) => Center(
                child: Text(
                  days[index].toString(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
