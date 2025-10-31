import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'rowsummary.dart';

class SubSummary extends StatelessWidget {
  final DateTime startFrom;
  final DateTime? endOn;
  const SubSummary({required this.startFrom, required this.endOn});

  @override
  Widget build(BuildContext context) {
    DateFormat formatter = DateFormat('EEE d MMM yyyy');
    return Container(
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Card(
          shadowColor: Colors.grey.shade300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      RowSummary(
                        keyVal: "Starting on",
                        value: "${formatter.format(startFrom)}",
                      ),
                      endOn != null
                          ? RowSummary(
                              keyVal: "Ending on",
                              value: "${formatter.format(endOn!)}",
                            )
                          : SizedBox(),
                    ],
                  ),
                ),
                flex: 1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
