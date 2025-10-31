import 'package:dailymoo/src/presentation/features/selectcity/controller/selectcity.dart';
import 'package:dough/dough.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

import 'buildcitycard.dart';

class BuildDetails extends StatelessWidget {
  final SelectCityController controller;
  final bool isQuickLogin;
  final String? path;
  const BuildDetails({
    Key? key,
    required this.controller,
    required this.isQuickLogin,
    required this.path,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.all(30),
          child: Text(
            "Select City",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        //condition if city empty
        VxConditional(
          condition: controller.cities.isEmpty,
          builder: (context) => Center(
            child: TextButton(
                onPressed: () async {
                  await controller.getLocation();
                },
                child: "Refresh".text.makeCentered()),
          ),
          fallback: (context) => GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: 50,
            ),
            itemCount: controller.cities.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.9,
            ),
            // itemBuilder: (context, index) {
            //  return PressableDough(
            //     child: BuildCityCard(
            //       cityName: controller.cities[index],
            //       index: index,
            //       controller: controller,
            //       isQuickLogin: isQuickLogin,
            //       path: path,
            //     ),
            //   );
            // },
            itemBuilder: (context, index) {
              final city = controller.cities[index];
              return PressableDough(
                child: BuildCityCard(
                  cityName: city['region'],
                  cityId: city['id'],
                  index: index,
                  controller: controller,
                  isQuickLogin: isQuickLogin,
                  path: path,
                ),
              );
            },
          ),
        ),
      ],
    ).scrollVertical();
  }
}
