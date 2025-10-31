import 'dart:ui' as ui;

import 'package:async/async.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart'
    as pc;
import 'package:dailymoo/src/infrastructure/models/recent_transactions.dart';
import 'package:dailymoo/src/infrastructure/repositories/product.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TransactionDetails extends StatefulWidget {
  final Transaction transaction;

  const TransactionDetails({Key? key, required this.transaction})
      : super(key: key);

  @override
  _TransactionDetailsState createState() => _TransactionDetailsState();
}

class _TransactionDetailsState extends State<TransactionDetails> {
  List<pc.Product> _productList = [];
  List<String> _pidList = [];
  DateFormat formatter = DateFormat('EE dd-MM-yy');
  DateFormat timeFormat = DateFormat("hh:mm a");
  late AsyncMemoizer asyncMemoizer;
  late pc.ProductCategory productCategory;

  @override
  void initState() {
    super.initState();
    asyncMemoizer = AsyncMemoizer();
  }

  getDataFromHiveBox() async {
    asyncMemoizer.runOnce(() async {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String reg = pref.getString('addr') ?? '';
      var _productResponse = await ProductImplementation().getLocalProducts();
      _productResponse.fold((error) => print(error.message),
          (product) => productCategory = product);
      // Box b = await Hive.openBox("productCategory");
      // productCategory = b.values.last as pc.ProductCategory;
      productCategory.products!.forEach((p) {
        widget.transaction.products!.forEach((e) {
          if (e!.id == p.id && reg == p.region) {
            _productList.add(p);
            _pidList.add(p.id!);
          }
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        child: FutureBuilder(
            future: getDataFromHiveBox(),
            builder: (context, snapshot) {
              if (_productList.isEmpty) {
                return Loader();
              }
              return Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 20,
                ),
                child: ListView(
                  shrinkWrap: true,
                  // mainAxisSize: MainAxisSize.min,
                  children: [
                    _modalTitle(widget.transaction),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: BouncingScrollPhysics(),
                      itemCount: _productList.length,
                      itemBuilder: (context, index) {
                        int i = _pidList
                            .indexOf(widget.transaction.products![index]!.id!);
                        return _detail(_productList[i],
                            widget.transaction.products![index]!);
                      },
                    ),
                  ],
                ),
              );
            }),
      ),
    );
  }

  Widget _modalTitle(Transaction transaction) {
    String formatted = formatter.format(DateTime.parse(transaction.tdate!));
    String time = timeFormat
        .format(DateTime.parse("${transaction.tdate} ${transaction.ttime}"));
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "#${transaction.description}",
              style: TextStyle(
                color: AppColor.darkText,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            RichText(
              text: TextSpan(
                text: "Debited at: ",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
                children: [
                  TextSpan(
                    text: "$time, $formatted",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                      fontSize: 14,
                    ),
                  )
                ],
              ),
            )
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

  Widget _detail(pc.Product p, TransactionProduct product) {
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
                imageUrl: p.icon == null
                    ? AppConstants.DEFAULT_IMAGE
                    : "${ApiService.ASSETS_API}${p.icon}",
                placeholder: (context, url) => Image.asset(
                  "assets/icons/placeholder.png",
                  height: 100,
                  width: 100,
                ),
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
                          "Quantity",
                          style: TextStyle(
                            color: AppColor.primaryColor,
                            fontSize: 13,
                          ),
                        ),
                        Spacer(),
                        Text(
                          product.quantity!,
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
                          "Packs",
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
                          "Price",
                          style: TextStyle(
                            color: AppColor.primaryColor,
                            fontSize: 13,
                          ),
                        ),
                        Spacer(),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.currency_rupee,
                              size: 14,
                              color: AppColor.primaryColor,
                            ),
                            Text(
                              "${product.price}",
                              style: TextStyle(
                                color: AppColor.primaryColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
