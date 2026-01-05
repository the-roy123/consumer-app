import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/models/address.model.dart';
import 'package:dailymoo/src/core/services/Http.service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/core/styles.dart';
import 'package:dailymoo/src/presentation/features/help/ui/widegts/help_screen.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/address_controller.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/views/address_form_page.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../../../../../core/di/injection.dart';

class AddressPage extends StatefulWidget {
  const AddressPage({super.key});

  @override
  State<AddressPage> createState() => _AddressPageState();
}

class _AddressPageState extends State<AddressPage> {
  bool _isFetching = true;
  List<AddressModel> _addressList = [];
  bool _hasError = false;
  String _errorMsg = "";
  bool _isAllowedToAdd = false;

  @override
  void initState() {
    super.initState();
    checkPermission();
    getAddresses();
  }

  Future<void> checkPermission() async {
    final http = HttpService();
    try {
      final permission = await http.getPermission();
      if (permission['allowed_to_add_address'] != null) {
        if (permission['allowed_to_add_address']) {
          setState(() {
            _isAllowedToAdd = true;
          });
        }
      }
    } catch (_) {}
  }

  Future<void> getAddresses() async {
    final http = HttpService();
    try {
      final addresses = await http.listAddress();
      setState(() {
        _isFetching = false;
        _errorMsg = "";
        _hasError = false;
        _addressList = addresses;
      });
    } catch (_) {
      setState(() {
        _isFetching = false;
        _errorMsg = "Something went wrong";
        _hasError = true;
        _addressList = [];
      });
    }
  }

  Widget addressCard({
    required AddressModel address,
    required String title,
    required String subtitle,
    required String addr,
    required String label,
    required VoidCallback onEdit,
    required VoidCallback onDelete,
  }) {
    IconData labelIcon = label == 'Home'
        ? Icons.home_filled
        : label == 'Work'
        ? Icons.work_outline
        : Icons.location_on_outlined;

    return Container(
      margin: EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ✅ Header Row: Name + Label Icon + Edit Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Icon(labelIcon, size: 18, color: Colors.green.shade600),
                      SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          title,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColor.primaryColor,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),

                /// Edit Button (only if editable)
                if (address.isEditable ?? false)
                  InkWell(
                    onTap: onEdit,
                    child: Row(
                      children: [
                        Icon(
                          Icons.edit_outlined,
                          size: 16,
                          color: Colors.green,
                        ),
                        SizedBox(width: 4),
                        Text(
                          "Edit",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),

            SizedBox(height: 6),

            /// ✅ Phone Row (aligned beside name area)
            Row(
              children: [
                Icon(
                  Icons.phone_outlined,
                  size: 14,
                  color: Colors.grey.shade600,
                ),
                SizedBox(width: 4),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                ),
              ],
            ),

            SizedBox(height: 10),

            /// Divider
            Container(
              height: 1,
              color: Colors.grey.shade300.withValues(alpha: 0.6),
            ),

            SizedBox(height: 10),

            /// ✅ Address row (multi-line)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    addr,
                    style: TextStyle(
                      fontSize: 13.5,
                      height: 1.4,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,

      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_image.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: _isFetching
              ? Loader()
              : ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    PageHeader(
                      shouldPop: true,
                      subHeader: 'my',
                      header: 'Addresses',
                    ),

                    SizedBox(height: 10),

                    /// Empty View
                    _addressList.isEmpty
                        ? Column(
                            children: [
                              150.heightBox,
                              Lottie.asset(
                                "assets/lottie/empty_bag.json",
                                height: 180,
                              ),
                              Text(
                                "No addresses",
                                style: AppTextStyle.smallHeader,
                              ),
                            ],
                          )
                        /// List of Addresses
                        : ListView.builder(
                            itemCount: _addressList.length,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              var address = _addressList[index];
                              return Container(
                                margin: EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 10,
                                ),
                                child: addressCard(
                                  address: address,
                                  title: address.deliverTo ?? "",
                                  subtitle: address.deliverCno ?? "",
                                  addr: address.addr ?? "",
                                  label: address.label,
                                  onEdit: () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => AddressFormPage(
                                          formAction: AddressFormAction.edit,
                                          addressData: address,
                                        ),
                                      ),
                                    );
                                    checkPermission();
                                    getAddresses();
                                  },
                                  onDelete: () {
                                    // Later add confirm dialog + delete API
                                    print('Delete pressed');
                                  },
                                ),
                              );
                            },
                          ),

                    SizedBox(height: 90),
                  ],
                ),
        ),
      ),

      /// ✅ Add Address Button
      // bottomNavigationBar: Container(
      //   padding: EdgeInsets.fromLTRB(12, 8, 12, 25),
      //   decoration: BoxDecoration(
      //     color: Colors.white,
      //     boxShadow: [
      //       BoxShadow(
      //         color: Colors.black12,
      //         blurRadius: 8,
      //         offset: Offset(0, -2),
      //       ),
      //     ],
      //     border: Border(
      //       top: BorderSide(color: Colors.grey.shade300, width: 1),
      //     ),
      //   ),
      //   child: SizedBox(
      //     height: 52,
      //     child: _addressList.length == 0
      //         ? ElevatedButton(
      //             onPressed: () async {
      //               await Navigator.push(
      //                 context,
      //                 MaterialPageRoute(
      //                   builder: (_) =>
      //                       AddressFormPage(formAction: AddressFormAction.add),
      //                 ),
      //               );
      //               getAddresses();
      //             },
      //             style: ElevatedButton.styleFrom(
      //               backgroundColor: AppColor.primaryColor,
      //               shape: RoundedRectangleBorder(
      //                 borderRadius: BorderRadius.circular(10),
      //               ),
      //             ),
      //             child: Text(
      //               '+ Add Address',
      //               style: TextStyle(
      //                 fontSize: 16,
      //                 fontWeight: FontWeight.w600,
      //                 color: Colors.white,
      //               ),
      //             ),
      //           )
      //         : ElevatedButton(
      //             onPressed: () async {
      //               await Navigator.push(
      //                 context,
      //                 MaterialPageRoute(
      //                   builder: (_) =>
      //                       AddressFormPage(formAction: AddressFormAction.add),
      //                 ),
      //               );
      //               getAddresses();
      //             },
      //             style: ElevatedButton.styleFrom(
      //               backgroundColor: AppColor.primaryColor,
      //               shape: RoundedRectangleBorder(
      //                 borderRadius: BorderRadius.circular(10),
      //               ),
      //             ),
      //             child: ElevatedButton(
      //               onPressed: () async {
      //                 final SharedPreferencesService pref =
      //                     getIt<SharedPreferencesService>();
      //                 String cno =
      //                     (await pref.getString(SpConstants.CONTACT_NUMBER)) ??
      //                     '';
      //                 Get.to(
      //                   () => HelpScreen(username: "", email: "", cno: cno),
      //                 );
      //               },
      //               style: ElevatedButton.styleFrom(
      //                 minimumSize: Size(360, 60),
      //                 backgroundColor: AppColor.primaryColor,
      //                 shape: RoundedRectangleBorder(
      //                   borderRadius: BorderRadius.circular(30),
      //                 ),
      //               ),
      //               child: Padding(
      //                 padding: EdgeInsets.all(6),
      //                 child: Text(
      //                   'Contact Customer Care',
      //                   style: TextStyle(
      //                     color: Colors.white,
      //                     fontWeight: FontWeight.bold,
      //                     fontSize: 14,
      //                   ),
      //                   textAlign: TextAlign.center,
      //                 ),
      //               ),
      //             ),
      //           ),
      //   ),
      // ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 25),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
          border: Border(top: BorderSide(color: Colors.grey, width: 0.5)),
        ),
        child: SizedBox(
          height: 52,
          child: _addressList.isEmpty
              // ------------------ NO ADDRESS ------------------
              ? ElevatedButton(
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            AddressFormPage(formAction: AddressFormAction.add),
                      ),
                    );
                    getAddresses();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    '+ Add Address',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                )
              // ------------------ ADDRESS EXISTS ------------------
              : ElevatedButton(
                  onPressed: () async {
                    final SharedPreferencesService pref =
                        getIt<SharedPreferencesService>();
                    String cno =
                        (await pref.getString(SpConstants.CONTACT_NUMBER)) ??
                        '';
                    Get.to(() => HelpScreen(username: "", email: "", cno: cno));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Contact Customer Care',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
        ),
      ),
    );
  }
}
