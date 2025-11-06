import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/infrastructure/models/address_model.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/presentation/features/addresslist/ui/choose_address.dart';
import 'package:dailymoo/src/presentation/features/googlepick/ui/google_pick.dart';
import 'package:dailymoo/src/presentation/features/newcheckout/controller/newcheckout.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/address_controller.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/views/address_form_page.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

import 'header.dart';

class SelectAddress extends StatelessWidget {
  final NewCheckoutController controller;
  final String pid;
  final String adid;
  final List<Map<String, String>> finalMap;
  final bool isModifying;
  final Map<String, dynamic> subMap;
  final String cutoff;
  final Function notAvailableDialog;
  final Function modifyDialog;
  final Product product;

  const SelectAddress({
    required this.controller,
    required this.pid,
    required this.adid,
    required this.finalMap,
    required this.isModifying,
    required this.subMap,
    required this.cutoff,
    required this.notAvailableDialog,
    required this.modifyDialog,
    required this.product,
  });

  String getAddress() {
    String address = "";
    try {
      if (controller.selectedAddress!.address == null) {
        address = "No Address";
      } else {
        address =
            ((controller.selectedAddress?.addr ??
                    controller.selectedAddress?.address ??
                    controller.address.address!.last?.addr ??
                    controller.address.address!.last?.address) !=
                null)
            ? "${controller.selectedAddress?.addr ?? controller.selectedAddress?.address ?? controller.address.address!.last?.addr ?? controller.address.address!.last?.address}"
            : "No Address";
      }
    } catch (e) {
      print(e);
    }
    return address;
  }

  // int getPrice() {
  //   int price = 0;
  //   try {
  //     if (controller.prod.price == null) {
  //       price = 0;
  //     } else {
  //       price = (controller.selectedAddress?.price != null)
  //           ? (controller.selectedAddress!.price)
  //           : 0;
  //     }
  //   } catch (e) {
  //     print(e);
  //   }
  //   return price;
  // }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Header(name: "Delivery Address"),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Card(
            child: InkWell(
              onTap: () {
                if (!controller.selectedAddress!.addr.isEmptyOrNull) {
                  showModalBottomSheet<Address>(
                    isScrollControlled: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                    ),
                    context: context,
                    builder: (BuildContext context) {
                      return AddressList(
                        addressList: controller.address.address,
                        pid: product.id == null ? "" : product.id!,
                        selectedAddress: controller.selectedAddress,
                      );
                    },
                  ).then((value) async {
                    if (value != null) {
                      await controller.newAddress(
                        value: value,
                        pid: pid,
                        adid: adid,
                        finalMap: finalMap,
                        isModifying: isModifying,
                        subMap: subMap,
                        cutoff: cutoff,
                        notAvailableDialog: notAvailableDialog,
                        modifyDialog: modifyDialog,
                        product: product,
                      );
                    }
                  });
                } else {
                  String lat = "0.0";
                  String lng = "0.0";
                  if (controller.address.address!.isNotEmpty) {
                    lat = (controller.address.address?.last == null
                        ? "0.0"
                        : controller.address.address?.last!.latitude)!;
                    lng = (controller.address.address?.last == null
                        ? "0.0"
                        : controller.address.address?.last!.longitude)!;
                  }
                  Navigator.of(context)
                      .push(
                        MaterialPageRoute(
                          builder: (context) => AddressFormPage(
                            formAction: AddressFormAction.add,
                          ),
                        ),
                      )
                      .then((value) async {
                        if (value != null) {
                          await controller.newAddress(
                            value: value,
                            pid: pid,
                            adid: adid,
                            finalMap: finalMap,
                            isModifying: isModifying,
                            subMap: subMap,
                            cutoff: cutoff,
                            notAvailableDialog: notAvailableDialog,
                            modifyDialog: modifyDialog,
                            product: product,
                          );
                        }
                      });
                }
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: getAddress() != 'No Address'
                    ? Row(
                        children: [
                          Expanded(
                            flex: 6,
                            child: AutoSizeText.rich(
                              TextSpan(
                                text:
                                    "${controller.selectedAddress?.label ?? "Home"}\n",
                                children: [
                                  TextSpan(
                                    text:
                                        "${controller.selectedAddress?.deliverTo ?? ""}, ${controller.selectedAddress?.deliverCno ?? ""}",
                                    style: TextStyle(
                                      color: Colors.black87,
                                      fontSize: 14,
                                    ),
                                  ),
                                  TextSpan(
                                    text:
                                        "\n${(controller.selectedAddress?.bid == "0") ? "(Not servicable)" : ""} ${getAddress()}",
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                              softWrap: true,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                color: (controller.selectedAddress?.bid == "0")
                                    ? Colors.grey
                                    : Colors.black87,
                                fontSize: 14,
                              ),
                              minFontSize: 14,
                              maxLines: 4,
                            ),
                          ),
                          Expanded(
                            child: Icon(
                              Icons.keyboard_arrow_down,
                              color: AppColor.primaryColor,
                              size: 24,
                            ),
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          Expanded(
                            flex: 6,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.add,
                                  color: AppColor.primaryColor,
                                  size: 24,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  "Add Address",
                                  style: TextStyle(
                                    color: AppColor.primaryColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
