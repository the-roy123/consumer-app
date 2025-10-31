import 'package:badges/badges.dart' as Badges;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/infrastructure/models/customer_order.dart';
import 'package:dailymoo/src/presentation/features/recentorderdetails/ui/recent_order_details.dart';
import 'package:dailymoo/src/presentation/features/recentsubscription/controller/recentsub.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CustomTile extends StatelessWidget {
  final Order orders;
  final RecentSubscriptionController controller;
  const CustomTile({
    Key? key,
    required this.orders,
    required this.controller,
  }) : super(key: key);

  Widget _icon(String image, String quantity, Order orders) {
    String icon = "";
    controller.productCategory.products!.forEach((e) {
      if (e.id == image) {
        icon = e.icon!;
      }
    });
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Badges.Badge(
        showBadge: (quantity == '1') ? false : true,
        badgeStyle: Badges.BadgeStyle(
          badgeColor: Colors.brown,
        ),
        badgeContent: Padding(
          padding: EdgeInsets.all(1.0),
          child: Text(
            quantity,
            style: TextStyle(color: Colors.white),
          ),
        ),
        child: CachedNetworkImage(
          imageUrl: (icon.isEmpty)
              ? AppConstants.DEFAULT_IMAGE
              : "${ApiService.ASSETS_API}$icon",
          placeholder: (context, url) =>
              Image.asset("assets/icons/placeholder.png"),
          imageBuilder: (context, imageProvider) => Container(
            height: 40,
            width: 40,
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

  Future _orderDialog(BuildContext context, Order orders, String? delivery) {
    return showModalBottomSheet<void>(
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(
            10,
          ),
          topRight: Radius.circular(
            10,
          ),
        ),
      ),
      context: context,
      builder: (BuildContext context) {
        return RecentOrderDetails(
          orders: orders,
          delivery: delivery!,
          productCategory: controller.productCategory,
          delivered: (orders.status != "outfordelivery" &&
              orders.status != "created" &&
              orders.status != "paid" &&
              orders.status != "cancelled" &&
              orders.status != "cannotdelivered" &&
              orders.status != "refunded"),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    DateFormat formatter = DateFormat('EE dd MMMM yyyy');
    String formatted = formatter.format(orders.created!.add(Duration(days: 1)));
    String delivery = "";
    Color statusColor;
    String status;
    if (orders.delivery!.products!.length != 0) {
      DateTime? deliveredOn = orders.delivery!.products![0]?.ddate;
      DateFormat deliveryFormat = DateFormat('hh:mm');
      delivery = deliveryFormat.format(deliveredOn!);
    }

    if (orders.status == "created") {
      status = "New";
      statusColor = Color(0xff1eaddd);
    } else if (orders.status == "paid") {
      status = "Processing";
      statusColor = Colors.orangeAccent;
    } else if (orders.status == "delivered") {
      status = "Delivered";
      statusColor = AppColor.primaryColor;
    } else if (orders.status == "cancelled") {
      status = "Cancelled";
      statusColor = Colors.redAccent;
    } else if (orders.status == "cannotdelivered") {
      status = "Cannot Delivered";
      statusColor = Colors.redAccent;
    } else if (orders.status == "outfordelivery") {
      status = "Out for delivery";
      statusColor = Colors.greenAccent;
    } else if (orders.status == "refunding") {
      status = "Refunding";
      statusColor = Colors.orangeAccent;
    } else if (orders.status == "partiallyrefunded") {
      status = "Partially Refunded";
      statusColor = AppColor.primaryColor;
    } else if (orders.status == "refunded") {
      status = "Refunded";
      statusColor = AppColor.testColor;
    } else if (orders.status == "partiallydelivered") {
      status = "Partially Delivered";
      statusColor = Colors.black;
    } else {
      status = orders.status!;
      statusColor = Colors.black;
    }
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            (orders.status == "delivered")
                ? "Delivered on $formatted"
                : "Delivery on $formatted",
            style: TextStyle(
              color: Colors.grey,
            ),
          ),
          Card(
            color: AppColor.backgroudColor,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                10,
              ),
            ),
            shadowColor: Colors.black38,
            child: Stack(
              children: [
                ListTile(
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "#${orders.id}",
                              style: TextStyle(
                                color: AppColor.darkText,
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 10),
                            Container(
                              color: Colors.transparent,
                              height: 60,
                              width: double.infinity,
                              child: ListView.builder(
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                itemCount: orders.products?.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return _icon(
                                      orders.products![index]!.id!,
                                      orders.products![index]!.quantity!,
                                      orders);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.currency_rupee,
                            size: 16,
                            color: AppColor.primaryColor,
                          ),
                          SizedBox(
                              width:
                                  4), // Adds a little space between the icon and the text
                          Text(
                            "${orders.amount}",
                            style: TextStyle(
                              color: AppColor.primaryColor,
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  onTap: () {
                    _orderDialog(context, orders, delivery);
                  },
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: EdgeInsets.only(top: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(
                            10,
                          ),
                          topLeft: Radius.circular(
                            10,
                          ),
                        ),
                        color: statusColor,
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          "$status",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
