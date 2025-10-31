import 'package:badges/badges.dart' as Badges;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/presentation/features/currentSubscription/controller/currentsubscription.dart';
import 'package:flutter/material.dart';

class SubIcon extends StatelessWidget {
  final CurrentSubscriptionController controller;
  final String image;
  final String quantity;
  const SubIcon({
    Key? key,
    required this.image,
    required this.quantity,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String icon = "";
    controller.productCategory.products!.forEach((e) {
      if (e.id == image) {
        icon = e.icon!;
      }
    });
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 10),
      child: Badges.Badge(
        showBadge: quantity != "0",
        badgeStyle: Badges.BadgeStyle(
          badgeColor: Colors.brown,
        ),
        badgeContent: Padding(
          padding: const EdgeInsets.all(3.0),
          child: Text(
            "$quantity",
            style: TextStyle(color: Colors.white),
          ),
        ),
        child: CachedNetworkImage(
          imageUrl: (icon.isEmpty)
              ? AppConstants.DEFAULT_IMAGE
              : "${ApiService.ASSETS_API}$icon",
          placeholder: (context, url) => Image.asset(
            "assets/icons/placeholder.png",
            height: 80,
            width: 80,
          ),
          imageBuilder: (context, imageProvider) => Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: imageProvider,
                fit: BoxFit.fill,
              ),
            ),
          ),
          errorWidget: (context, url, error) => Icon(Icons.error),
        ),
      ),
    );
  }
}
