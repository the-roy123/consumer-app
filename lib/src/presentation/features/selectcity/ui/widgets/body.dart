import 'package:dailymoo/src/core/services/Http.service.dart';
import 'package:dailymoo/src/presentation/features/selectcity/controller/selectcity.dart';
import 'package:flutter/material.dart';

import 'builddetails.dart';

class Body extends StatefulWidget {
  final SelectCityController controller;
  final bool isQuickLogin;
  final String? path;

  const Body({
    Key? key,
    required this.controller,
    required this.isQuickLogin,
    required this.path,
  }) : super(key: key);
  @override
  _BodyState createState() => _BodyState();
}

class _BodyState extends State<Body> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return ListView(
      children: [
        SizedBox(height: 30),
        SizedBox(
          width: size.width / 1.6,
          height: size.width / 1.6,
          child: AspectRatio(
            aspectRatio: 1,
            child: Image.asset("assets/intro/select-city.png"),
          ),
        ),
        BuildDetails(
          controller: widget.controller,
          isQuickLogin: widget.isQuickLogin,
          path: widget.path,
        ),
      ],
    );
  }
}
