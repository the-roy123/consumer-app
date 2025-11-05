import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/models/address.model.dart';
import 'package:dailymoo/src/core/providers/address.provider.dart';
import 'package:dailymoo/src/core/services/Http.service.dart';
import 'package:dailymoo/src/core/styles.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/address_controller.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/views/address_form_page.dart';
import 'package:dailymoo/src/presentation/shared/confirmdialog/ui/confirm_dialog.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:path/path.dart';
import 'package:provider/provider.dart';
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

  Future<String?> confirmDialog(BuildContext context, String adid) {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return Text('Hiiii');
        // Confirmdialog(adid: adid, addressController: controller);
      },
    );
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
            /// Header
            Text(
              title,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                  maxLines: null,
                  softWrap: true,
                ),
                TextButton(onPressed: onEdit, child: Text("Edit")),
              ],
            ),

            SizedBox(height: 5),
            Divider(height: 1, thickness: 1, color: Colors.grey.shade300),
            SizedBox(height: 10),

            /// Address row (multi-line)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: AppColor.darkText, size: 20),
                SizedBox(width: 8),

                /// Expand long text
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
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/background_image.png"),
              fit: BoxFit.fill,
            ),
          ),
          child: SafeArea(
            child: _isFetching
                ? Loader()
                : Stack(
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
                            condition: _addressList.isEmpty,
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
                                  itemCount: _addressList.length,
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    var address = _addressList[index];
                                    // var updatePrice = address?.price;
                                    return Container(
                                      margin: EdgeInsets.symmetric(
                                        horizontal: 15,
                                        vertical: 10,
                                      ),
                                      child: addressCard(
                                        title: address.deliverTo,
                                        subtitle: address.deliverCno,
                                        addr: address!.addr!,
                                        label: address.label,
                                        onEdit: () async {
                                          await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (Context) =>
                                                  AddressFormPage(
                                                    formAction:
                                                        AddressFormAction.edit,
                                                    addressData: address,
                                                  ),
                                            ),
                                          );
                                          getAddresses();
                                        },
                                        onDelete: () => print('delete clicked'),
                                      ),
                                    );
                                  },
                                ),
                                SizedBox(height: 80),
                                // if (!_isFetching && _addressList.length == 0)
                                Positioned(
                                  bottom: 20,
                                  left: 0,
                                  right: 0,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 40,
                                      vertical: 10,
                                    ),
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (Context) =>
                                                AddressFormPage(
                                                  formAction:
                                                      AddressFormAction.add,
                                                ),
                                          ),
                                        );
                                        getAddresses();
                                      },
                                      style: ElevatedButton.styleFrom(
                                        minimumSize: Size(360, 60),
                                        backgroundColor: AppColor.primaryColor,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            30,
                                          ),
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
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
