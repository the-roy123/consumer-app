import 'dart:ui';

import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';
import 'package:get/get.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:dailymoo/src/presentation/features/home/controller/home.dart';

class CategoryCard extends StatelessWidget {
  final HomeController controller;
  final String image;
  final String title;
  final int index;
  const CategoryCard({
    Key? key,
    required this.controller,
    required this.image,
    required this.title,
    required this.index,
  }) : super(key: key);
  String capitalize(String value) {
    return "${value[0].toUpperCase()}${value.substring(1)}";
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 8, bottom: 8, right: 12),
      child: GestureDetector(
        onTap: () {
          Get.offAll(() => GlobalNavBar(index: 1, cIndex: index + 1));
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: Colors.grey.shade200,
            ),
            borderRadius: BorderRadius.all(
              Radius.circular(10),
            ),
            boxShadow: [
              new BoxShadow(
                color: Colors.grey.shade200,
                blurRadius: 10.0,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.all(
              Radius.circular(10),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 3,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: 160,
                        maxWidth: 160,
                        minHeight: 120,
                        minWidth: 120,
                      ),
                      child: CachedNetworkImage(
                        imageUrl: image,
                        placeholder: (context, url) =>
                            Image.asset("assets/icons/placeholder.png"),
                        errorWidget: (context, url, error) => Icon(Icons.error),
                      ),
                    ),
                  ),
                  Flexible(
                    child: AutoSizeText(
                      capitalize(title),
                      textScaleFactor: 1,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      maxFontSize: 14,
                      minFontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
