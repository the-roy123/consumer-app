import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

class RowSummary extends StatelessWidget {
  final String keyVal;
  final String value;
  const RowSummary({
    required this.keyVal,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: AutoSizeText(
            keyVal,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
          ),
        ),
        Expanded(
          flex: 2,
          child: AutoSizeText(
            value,
            softWrap: true,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black54,
              fontSize: 14,
            ),
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}
