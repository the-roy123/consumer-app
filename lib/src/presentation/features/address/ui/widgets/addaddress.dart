import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/infrastructure/models/address_model.dart';
import 'package:dailymoo/src/presentation/features/googlepick/ui/google_pick.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/address_controller.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/views/address_form_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddAddress extends StatelessWidget {
  final List<Address?> addressList;
  const AddAddress({Key? key, required this.addressList}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
      child: ElevatedButton(
        onPressed: () {
          var lat = addressList.isEmpty
              ? 0.0
              : double.tryParse(addressList.last!.latitude!);
          var lng = addressList.isEmpty
              ? 0.0
              : double.tryParse(addressList.last!.longitude!);
          Get.to(() => AddressFormPage(formAction: AddressFormAction.add));
        },
        style: ElevatedButton.styleFrom(
          minimumSize: Size(360, 60),
          backgroundColor: AppColor.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(6),
          child: Text(
            '+ Add Address',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
