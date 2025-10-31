import 'package:flutter/material.dart';

import 'package:shimmer/shimmer.dart';

class ProductShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      direction: ShimmerDirection.ltr,
      // period: Duration(milliseconds: 5000),
      baseColor: Colors.grey.shade100,
      highlightColor: Colors.grey.shade200,
      child: Padding(
        padding: EdgeInsets.only(
          top: 16,
          left: 8,
          right: 8,
          bottom: 16,
        ),
        child: Container(
          height: 500,
          width: 300,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(16.0),
              bottomLeft: Radius.circular(16.0),
              topLeft: Radius.circular(16.0),
              topRight: Radius.circular(54),
            ),
          ),
        ),
      ),
    );
  }
}
