import 'dart:ui' as ui;

import 'package:async/async.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/infrastructure/models/customer_order.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart'
    as pc;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:velocity_x/velocity_x.dart';

class RecentOrderDetails extends StatefulWidget {
  final Order? orders;
  final String? delivery;
  final bool? delivered;
  final pc.ProductCategory productCategory;

  const RecentOrderDetails(
      {Key? key,
      this.orders,
      this.delivery,
      this.delivered,
      required this.productCategory})
      : super(key: key);

  @override
  _RecentOrderDetailsState createState() => _RecentOrderDetailsState();
}

class _RecentOrderDetailsState extends State<RecentOrderDetails> {
  DateFormat formatter = DateFormat('EE dd MMM yy');
  DateFormat dFormatter = DateFormat('EE dd MMM yy hh:mm a');
  String formatted = "";
  String dFormatted = "";

  // RoundedLoadingButtonController _downloadController =
  //     RoundedLoadingButtonController();

  late pc.ProductCategory productCategory;
  List<pc.Product> _productList = [];
  List<String> _pidList = [];
  late AsyncMemoizer asyncMemoizer;

  @override
  void initState() {
    super.initState();
    asyncMemoizer = AsyncMemoizer();
    getDataFromHiveBox();
  }

  getDataFromHiveBox() async {
    asyncMemoizer.runOnce(() async {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String reg = pref.getString('addr') ?? '';

      productCategory = widget.productCategory;
      List<pc.Product> productList = [];
      productCategory.products!.forEach((p) {
        if (widget.delivered!) {
          widget.orders!.delivery!.products!.forEach((e) {
            if (e!.id == p.id && reg == p.region) {
              productList.add(p);
              _pidList.add(p.id!);
            }
          });
        } else {
          widget.orders!.products!.forEach((e) {
            if (e!.id == p.id && reg == p.region) {
              productList.add(p);
              _pidList.add(p.id!);
            }
          });
        }
      });
      setState(() {
        _productList = productList;
      });
    });
  }

  Future downloadInvoice() async {
    String uri = "https://invoice.dailymoo.in/?oid=${widget.orders?.id}";
    if (await canLaunch(uri)) {
      await launch(uri, forceSafariVC: false, forceWebView: false);
    } else {
      throw 'Could not launch $uri';
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: 20,
            horizontal: 20,
          ),
          child: ListView(
            shrinkWrap: true,
            children: [
              _modalTitle(widget.orders!),
              _detailBuilder(),
              SizedBox(height: 10),
              widget.orders?.rider?.cno != null
                  ? _callToRider(widget.orders!)
                  : SizedBox(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _modalTitle(Order order) {
    formatted = formatter.format(order.created!);
    if (widget.delivered!) {
      dFormatted = order.delivery!.products!.first!.dtime!;
      formatted = formatter.format(order.delivery!.products!.first!.ddate!);
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "#${order.id}",
              style: TextStyle(
                color: AppColor.darkText,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            (widget.delivered!)
                ? RichText(
                    text: TextSpan(
                      text: "Delivered on: ",
                      style: TextStyle(
                        color: AppColor.primaryColor,
                        fontSize: 13,
                      ),
                      children: [
                        TextSpan(
                          text: "$formatted $dFormatted",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColor.primaryColor,
                            fontSize: 13,
                          ),
                        )
                      ],
                    ),
                  )
                : RichText(
                    text: TextSpan(
                      text: "Generated on: ",
                      style: TextStyle(
                        color: AppColor.primaryColor,
                        fontSize: 13,
                      ),
                      children: [
                        TextSpan(
                          text: "$formatted",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColor.primaryColor,
                            fontSize: 13,
                          ),
                        )
                      ],
                    ),
                  ),
            RichText(
              text: TextSpan(
                text: "Rider : ",
                style: TextStyle(
                  color: AppColor.primaryColor,
                  fontSize: 13,
                ),
                children: [
                  TextSpan(
                    text: "${widget.orders!.rider!.name}",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColor.primaryColor,
                      fontSize: 13,
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
        Spacer(),
        MaterialButton(
          color: Colors.grey.shade200,
          shape: CircleBorder(),
          child: Icon(
            Icons.close,
            color: Colors.grey.shade600,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }

  Widget _detailBuilder() {
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      primary: false,
      shrinkWrap: true,
      itemCount: _productList.length,
      itemBuilder: (BuildContext context, int index) {
        int i = (widget.delivered!)
            ? _pidList.indexOf(widget.orders!.delivery!.products![index]!.id!)
            : _pidList.indexOf(widget.orders!.products![index]!.id!);
        return (widget.delivered!)
            ? _deliveryDetails(
                widget.orders!.delivery!.products![index]!,
                widget.orders!.products![index]!,
                _productList[i],
                widget.orders!)
            : _orderDetails(
                widget.orders!.products![index]!,
                _productList[i],
                widget.orders!,
              );
      },
    );
  }

  Widget _orderDetails(OrderProduct product, pc.Product p, Order order) {
    return Card(
      color: AppColor.backgroudColor,
      elevation: 4,
      // shape: RoundedRectangleBorder(
      //   borderRadius: BorderRadius.circular(
      //     10,
      //   ),
      // ),
      shadowColor: Colors.black38,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 10,
        ),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: CachedNetworkImage(
                height: 100,
                width: 100,
                imageUrl: p.icon == null
                    ? AppConstants.DEFAULT_IMAGE
                    : "${ApiService.ASSETS_API}${p.icon}",
                placeholder: (context, url) =>
                    Image.asset("assets/icons/placeholder.png"),
                imageBuilder: (context, imageProvider) => Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: imageProvider,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.only(right: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "${p.name}",
                        textDirection: ui.TextDirection.ltr,
                        style: TextStyle(
                          color: AppColor.darkText,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Table(
                      columnWidths: const <int, TableColumnWidth>{
                        0: IntrinsicColumnWidth(),
                        1: FlexColumnWidth(),
                      },
                      children: [
                        TableRow(
                          children: [
                            Text(
                              "Pack: ",
                              style: TextStyle(
                                color: AppColor.primaryColor,
                                fontSize: 13,
                              ),
                            ),
                            Container(
                              child: Text(
                                p.package ?? '',
                                style: TextStyle(
                                  color: AppColor.primaryColor,
                                  fontSize: 13,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Text(
                              "Quantity: ",
                              style: TextStyle(
                                color: AppColor.primaryColor,
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              product.quantity ?? '',
                              style: TextStyle(
                                color: AppColor.primaryColor,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _deliveryDetails(DeliveryProduct deliveryProduct,
      OrderProduct orderProducts, pc.Product p, Order order) {
    return Card(
      color: AppColor.backgroudColor,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          10,
        ),
      ),
      shadowColor: Colors.black38,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 10,
        ),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: CachedNetworkImage(
                imageUrl: "${ApiService.ASSETS_API}${p.icon}",
                placeholder: (context, url) =>
                    Image.asset("assets/icons/placeholder.png"),
                imageBuilder: (context, imageProvider) => Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: imageProvider,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      p.name!,
                      textDirection: ui.TextDirection.ltr,
                      style: TextStyle(
                        color: AppColor.darkText,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        "Pack:",
                        style: TextStyle(
                          color: AppColor.primaryColor,
                          fontSize: 13,
                        ),
                      ),
                      Spacer(),
                      Expanded(
                        child: Text(
                          p.package!,
                          style: TextStyle(
                            color: AppColor.primaryColor,
                            fontSize: 13,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        "Ordered:",
                        style: TextStyle(
                          color: AppColor.primaryColor,
                          fontSize: 13,
                        ),
                      ),
                      SizedBox(
                        width: context.percentWidth * 20,
                      ),
                      Text(
                        orderProducts.quantity!,
                        style: TextStyle(
                          color: AppColor.primaryColor,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        "Delivered:",
                        style: TextStyle(
                          color: AppColor.primaryColor,
                          fontSize: 13,
                        ),
                      ),
                      SizedBox(
                        width: context.percentWidth * 18,
                      ),
                      Text(
                        deliveryProduct.quantity!,
                        style: TextStyle(
                          color: AppColor.primaryColor,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _callToRider(Order order) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              _makePhoneCall('tel:${widget.orders?.rider?.cno}');
            },
            child: Container(
              height: 40,
              width: 200,
              decoration: BoxDecoration(
                color: AppColor.primaryColor,
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: Colors.grey.shade500,
                    blurRadius: 1,
                    offset: Offset(0, 3),
                  ),
                ],
                borderRadius: BorderRadius.all(
                  Radius.circular(
                    30,
                  ),
                ),
              ),
              child: Center(
                child: Text(
                  "Call ${order.rider?.name?.split(" ").first}",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
        (order.status == "delivered")
            ? Expanded(
                child: Text('Work')
                // child: RoundedLoadingButton(
                //   controller: _downloadController,
                //   height: 40,
                //   width: 200,
                //   onPressed: () async {
                //     await downloadInvoice();
                //     // _downloadController.reset();
                //   },
                //   valueColor: AppColor.darkText,
                //   child: Text(
                //     "Invoice",
                //     style: TextStyle(
                //       fontSize: 13,
                //       color: Colors.black54,
                //     ),
                //   ),
                //   color: Colors.grey.shade200,
                // ),
              )
            : Center(),
      ],
    );
  }

  Future<void> _makePhoneCall(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}
