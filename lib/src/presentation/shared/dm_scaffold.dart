import 'package:flutter/material.dart';

class DMScaffold extends StatelessWidget {
  const DMScaffold({
    Key? key,
    required this.child,
    this.resizeToAvoidBottomInset = true,
  }) : super(key: key);

  final Widget child;
  final bool? resizeToAvoidBottomInset;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      body: DecoratedBox(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/background_image.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: child,
      ),
    );
  }
}
