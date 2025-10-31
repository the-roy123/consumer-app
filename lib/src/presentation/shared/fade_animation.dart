import 'package:flutter/material.dart';

class FadeAnimation extends StatelessWidget {
  final double delay;
  final Widget child;

  FadeAnimation({required this.delay, required this.child});

  double getOffsetValue(double currentVal) => (-30 + (30 * currentVal));

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.easeOut,
      duration: Duration(milliseconds: (500 * delay).round()),
      builder: (context, doubletween, _) {
        return Opacity(
          opacity: doubletween,
          child: Transform.translate(
            offset: Offset(0, getOffsetValue(doubletween)),
            child: child,
          ),
        );
      },
    );
  }
}
