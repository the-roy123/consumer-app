import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/styles.dart';
import 'package:dailymoo/src/presentation/features/address/controller/address.dart';
import 'package:dailymoo/src/presentation/features/address/ui/edit_address.dart';
import 'package:dailymoo/src/presentation/shared/confirmdialog/ui/confirm_dialog.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:velocity_x/velocity_x.dart';

import 'addaddress.dart';

class AddressBody extends StatelessWidget {
  final AddressController controller;
  const AddressBody({
    Key? key,
    required this.controller,
  }) : super(key: key);

  Future<String?> confirmDialog(BuildContext context, String adid) {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return Confirmdialog(
          adid: adid,
          addressController: controller,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ListView(
          shrinkWrap: true,
          children: [
            PageHeader(
              shouldPop: true,
              subHeader: 'my',
              header: 'Addresses',
            ),
            VxConditional(
              condition: controller.addressList.isEmpty,
              builder: (context) => Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  150.heightBox,
                  Container(
                    // height: double.infinity,
                    width: double.infinity,
                    child: Center(
                      child: Lottie.asset(
                        "assets/lottie/empty_bag.json",
                      ),
                    ),
                  ),
                  Text(
                    "No addresses",
                    textAlign: TextAlign.center,
                    style: AppTextStyle.smallHeader,
                  ),
                ],
              ),
              fallback: (context) => Column(
                children: [
                  ListView.builder(
                    itemCount: controller.addressList.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      var address = controller.addressList[index];
                      // var updatePrice = address?.price;
                      return Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 10,
                        ),
                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              10,
                            ),
                          ),
                          shadowColor: Colors.black38,
                          child: ListTile(
                            leading: address!.label == "Home"
                                ? Icon(
                                    Icons.home_outlined,
                                    color: AppColor.darkText,
                                    size: 36,
                                  )
                                : (address.label == "Work")
                                    ? Icon(
                                        Icons.work_outline,
                                        color: AppColor.darkText,
                                        size: 36,
                                      )
                                    : Icon(
                                        Icons.location_on_outlined,
                                        color: AppColor.darkText,
                                        size: 36,
                                      ),
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AutoSizeText(
                                  "${address.deliverTo ?? address.label ?? "Label"}",
                                  maxLines: 1,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppColor.darkText,
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Flexible(
                                      fit: FlexFit.tight,
                                      child: Text(
                                        "${address.deliverCno ?? " Number"}",
                                        maxLines: 1,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                    if (address.isServiceable)
                                      SizedBox()
                                    else
                                      Flexible(
                                        child: DecoratedBox(
                                          decoration: BoxDecoration(
                                              // color: const Color(0xFFE44D2E),
                                              color: const Color(0xFFAB6465),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 4.0),
                                            child: Text(
                                              'Not Serviceable',
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.white,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                                  ],
                                ),
                              ],
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 5,
                                ),
                                AutoSizeText(
                                  address.addr ?? "Not found",
                                  maxLines: 3,
                                  style: TextStyle(fontSize: 14),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          showModalBottomSheet(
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
                                            builder: (BuildContext _context) {
                                              return EditAddress(
                                                address: address,
                                                adid: address.id!,
                                              );
                                            },
                                          ).then((value) {
                                            if (value != null) {
                                              controller.getAddress(pid: "1");
                                            }
                                          });
                                        },
                                        child: Container(
                                          padding:
                                              EdgeInsets.symmetric(vertical: 8),
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            border: Border(
                                              right: BorderSide(
                                                  color: Colors.grey,
                                                  width: 0.5),
                                            ),
                                          ),
                                          child: Text(
                                            "Edit",
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: AppColor.primaryColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          confirmDialog(context, address.id!);
                                        },
                                        child: Container(
                                          padding:
                                              EdgeInsets.symmetric(vertical: 8),
                                          alignment: Alignment.center,
                                          child: Text(
                                            "Delete",
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.orange,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
        Positioned(
          bottom: 20,
          left: 0,
          right: 0,
          child: AddAddress(addressList: controller.addressList),
        ),
      ],
    );
  }
}
