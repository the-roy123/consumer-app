import 'package:dailymoo/src/core/app_color.dart';
import 'package:flutter/material.dart';
import 'package:scratcher/scratcher.dart';

class ScratchBox extends StatefulWidget {
  ScratchBox({
    required this.offer,
    required this.onScratch,
    this.animation,
    required this.scratchCard,
    required this.icons,
  });

  final String offer;
  final VoidCallback onScratch;
  final Animation<double>? animation;
  final String scratchCard;
  final String icons;

  @override
  _ScratchBoxState createState() => _ScratchBoxState();
}

class _ScratchBoxState extends State<ScratchBox> {
  bool isScratched = false;
  double opacity = 0.8;
  double threshold = 25;

  @override
  Widget build(BuildContext context) {
    var icon = AnimatedOpacity(
      opacity: opacity,
      duration: const Duration(milliseconds: 500),
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.backgroudColor,
          borderRadius: BorderRadius.all(
            Radius.circular(
              15,
            ),
          ),
        ),
        height: 300,
        width: 300,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedOpacity(
              duration: Duration(milliseconds: 500),
              opacity: opacity - 0.2,
              child: Image.asset(
                widget.icons,
                height: 80,
                width: 80,
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.currency_rupee,
                  size: 36,
                  color: (isScratched)
                      ? AppColor.primaryColor
                      : AppColor.primaryColor.withOpacity(0.5),
                ),
                Text(
                  "${widget.offer}",
                  style: TextStyle(
                    color: (isScratched)
                        ? AppColor.primaryColor
                        : AppColor.primaryColor.withOpacity(0.5),
                    fontWeight: FontWeight.bold,
                    fontSize: 44,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
    return Container(
      height: 300,
      width: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(
            15,
          ),
        ),
      ),
      child: Scratcher(
        accuracy: ScratchAccuracy.high,
        image: Image.asset(
          widget.scratchCard,
          fit: BoxFit.fill,
        ),
        brushSize: 50,
        threshold: threshold,
        onThreshold: () {
          setState(() {
            opacity = 1;
            isScratched = true;
          });
          widget.onScratch.call();
        },
        child: Container(
          child: widget.animation == null
              ? icon
              : ScaleTransition(
                  scale: widget.animation!,
                  child: icon,
                ),
        ),
      ),
    );
  }

  // Widget _scratchImage() {
  //   return Container(
  //     decoration: BoxDecoration(
  //       color: DARK_BACK,
  //       border: Border.all(
  //         color: PRIMARY_COLOR.withOpacity(0.1),
  //       ),
  //       borderRadius: BorderRadius.only(
  //         topRight: Radius.circular(
  //           15,
  //         ),
  //         bottomLeft: Radius.circular(
  //           15,
  //         ),
  //       ),
  //     ),
  //     child: Stack(
  //       children: [
  //         Center(
  //           child: SizedBox(
  //             height: 50,
  //             width: 50,
  //             child: Image.asset("assets/icons/gift.png"),
  //           ),
  //         ),
  //         Positioned(
  //           left: -70,
  //           top: -70,
  //           child: CircleAvatar(
  //             radius: 70,
  //             backgroundColor: TEST_COLOR,
  //           ),
  //         ),
  //         Positioned(
  //           left: -60,
  //           top: -ScreenUtil().setWidth(90),
  //           child: CircleAvatar(
  //             radius: 70,
  //             backgroundColor: PRIMARY_COLOR,
  //           ),
  //         ),
  //         Positioned(
  //           right: -70,
  //           bottom: -70,
  //           child: CircleAvatar(
  //             radius: 70,
  //             backgroundColor: PRIMARY_COLOR,
  //           ),
  //         ),
  //         Positioned(
  //           right: -60,
  //           bottom: -ScreenUtil().setWidth(90),
  //           child: CircleAvatar(
  //             radius: 70,
  //             backgroundColor: TEST_COLOR,
  //           ),
  //         )
  //       ],
  //     ),
  //   );
  // }
}
