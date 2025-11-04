import 'package:dailymoo/src/core/providers/app.provider.dart';
import 'package:dailymoo/src/core/providers/region.provider.dart';
import 'package:dailymoo/src/presentation/features/selectcity/controller/selectcity.dart';
import 'package:dough/dough.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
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
      final regionProvider = Provider.of<RegionProvider>(context);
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
          VxConditional(
              condition: regionProvider.allRegions.isEmpty,
              builder: (context) => Center(
                  child: TextButton(
                      onPressed: () async {
                          await regionProvider.setAllRegions();
                      },
                      child: "Refresh".text.makeCentered()),
                  ),
          fallback: (context) => GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: 50,
            ),
            itemCount: regionProvider.allRegions.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.9,
            ),
            itemBuilder: (context, index) {
              final city = regionProvider.allRegions[index];
              return PressableDough(
                child: BuildCityCard(
                  cityName: city.name,
                  cityId: city.id,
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