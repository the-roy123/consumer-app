import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/models/address.model.dart';
import 'package:dailymoo/src/core/services/Http.service.dart';
import 'package:dailymoo/src/core/styles.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/address_controller.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/views/address_form_page.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:velocity_x/velocity_x.dart';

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

  @override
  void initState() {
    super.initState();
    getAddresses();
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
    required String title,
    required String subtitle,
    required String addr,
    required String label,
    required VoidCallback onEdit,
    required VoidCallback onDelete,
  }) {
    IconData icon = label == 'Home'
        ? Icons.home
        : label == 'Work'
        ? Icons.work_outline
        : Icons.location_on_outlined;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Name
            Text(
              title,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),

            /// Phone + Edit button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                    maxLines: null,
                    softWrap: true,
                  ),
                ),
                TextButton(onPressed: onEdit, child: Text("Edit")),
              ],
            ),

            SizedBox(height: 5),
            Divider(height: 1, thickness: 1, color: Colors.grey.shade300),
            SizedBox(height: 10),

            /// Address row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: AppColor.darkText, size: 20),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    addr,
                    style: TextStyle(fontSize: 13, color: Colors.black87),
                    maxLines: null,
                    softWrap: true,
                  ),
                ),
              ],
            ),

            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: onDelete,
                  child: Text("Delete", style: TextStyle(color: Colors.red)),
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
                                  title: address.deliverTo ?? "",
                                  subtitle: address.deliverCno ?? "",
                                  addr: address.addr ?? "",
                                  label: address.label ?? "",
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
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(12, 8, 12, 25),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
          border: Border(
            top: BorderSide(color: Colors.grey.shade300, width: 1),
          ),
        ),
        child: SizedBox(
          height: 52,
          child: ElevatedButton(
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
            child: Text(
              '+ Add Address',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
