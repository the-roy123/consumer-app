import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/infrastructure/models/address_model.dart';
import 'package:dailymoo/src/presentation/features/addresslist/controller/addresslist.dart';
import 'package:dailymoo/src/presentation/features/googlepick/ui/google_pick.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/address_controller.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/views/address_form_page.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class AddressList extends StatefulWidget {
  final List<Address?>? addressList;
  final String pid;
  final selectedAddress;

  const AddressList({
    Key? key,
    required this.addressList,
    required this.pid,
    required this.selectedAddress,
  }) : super(key: key);

  @override
  _AddressListState createState() => _AddressListState();
}

class _AddressListState extends State<AddressList> {
  Address? selectedRadio;
  AddressModel? _address;
  List<Address?> _addressList = [];

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      context.read<AddressListController>().initValue();
      context.read<AddressListController>().getSelectedRegion();
    });
    _addressList = widget.addressList!;
    print('%%%%%%%%%%%%%%%Address');

    if ((_addressList.length) != 0) {
      selectedRadio = _addressList.first;
    }
  }

  changeValue(Address val) {
    setState(() {
      selectedRadio = val;
    });
  }

  getUserAddress() async {
    _address = await AddressListController().getAddress(pid: widget.pid);
    print('%%%%%%%%%%%%%%%Address');
    setState(() {
      _addressList = _address!.address!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: double.infinity,
        child: Consumer<AddressListController>(
          builder: (context, controller, _) {
            return controller.appState == AppState.Busy
                ? Loader()
                : ListView(
                    shrinkWrap: true,
                    //mainAxisSize: MainAxisSize.min,
                    children: [
                      _titleText(),
                      _body(_addressList, controller),
                      if (_addressList.isNotEmpty) _addAddress(context),
                    ],
                  );
          },
        ),
      ),
    );
  }

  Widget _titleText() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "select",
                style: TextStyle(color: AppColor.darkText, fontSize: 18),
              ),
              Text(
                "Address",
                style: TextStyle(
                  color: AppColor.darkText,
                  fontWeight: FontWeight.bold,
                  fontSize: 21,
                ),
              ),
            ],
          ),
          Spacer(),
          MaterialButton(
            color: Colors.grey.shade200,
            shape: CircleBorder(),
            child: Icon(Icons.close, color: Colors.grey.shade600),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _body(List<Address?> addressList, AddressListController controller) {
    return ListView.builder(
      shrinkWrap: true,
      physics: BouncingScrollPhysics(),
      itemCount: addressList.length,
      itemBuilder: (BuildContext context, int index) {
        return _radioItem(_addressList[index]!, index, controller);
      },
    );
  }

  Widget _radioItem(
    Address address,
    int index,
    AddressListController controller,
  ) {
    String a = ((address.addr ?? address.address) != null)
        ? "${address.deliverTo ?? ""}, ${address.deliverCno ?? ""}\n${address.addr ?? address.address}"
        : "Not Found";
    bool isSelected = widget.selectedAddress.id == address.id;
    return Stack(
      children: [
        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          shadowColor: Colors.black38,
          child: GestureDetector(
            onTap: () {
              if (address.bid != "0" &&
                  !((address.subStatus ?? false) ||
                      (address.notAvailable ?? false))) {
                if ((address.region == controller.selectedRegion)) {
                  changeValue(address);
                  Navigator.pop(context, selectedRadio);
                } else {
                  Fluttertoast.showToast(msg: "Please Change Your Address");
                }
              } else if ((address.subStatus ?? false)) {
                Fluttertoast.showToast(msg: "Already subscribed kindly modify");
              } else {
                Fluttertoast.showToast(msg: "Not Available");
              }
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: (address.bid == "0")
                    ? Colors.grey
                    : isSelected
                    ? AppColor.primaryColor
                    : Colors.white,
              ),
              child: ListTile(
                leading: Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: (address.bid == "0")
                        ? Colors.grey
                        : isSelected
                        ? AppColor.secondaryColor.withOpacity(0.8)
                        : AppColor.primaryColor.withOpacity(0.8),
                    borderRadius: BorderRadius.all(Radius.circular(50)),
                  ),
                  child: Icon(
                    (address.label == "Home") ? Icons.home : Icons.apartment,
                    color: Colors.white,
                  ),
                ),
                title: AutoSizeText(
                  "$a ${(address.bid == "0")
                      ? "(Not serviceable)"
                      : address.region != controller.selectedRegion
                      ? "(Product not available)"
                      : ""}",
                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : (address.bid == "0" ||
                              (address.region != controller.selectedRegion))
                        ? Colors.grey
                        : AppColor.darkText,
                    fontSize: 14,
                  ),
                  maxLines: 4,
                ),
              ),
            ),
          ),
        ),
        ((address.subStatus ?? false) || (address.notAvailable ?? false))
            ? Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: EdgeInsets.only(top: 5),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(10),
                        topLeft: Radius.circular(10),
                      ),
                      color: (address.notAvailable ?? true)
                          ? Colors.grey.shade200
                          : Colors.blueAccent,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        (address.notAvailable ?? false)
                            ? "Not available"
                            : "Already subscribed",
                        style: TextStyle(
                          color: (address.notAvailable ?? true)
                              ? Colors.black54
                              : Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            : SizedBox(),
      ],
    );
  }

  Widget _addAddress(BuildContext context) {
    return InkWell(
      onTap: () {
        String lat = "0.0";
        String lng = "0.0";
        if (_addressList.isNotEmpty) {
          lat = (_addressList.last == null
              ? "0.0"
              : _addressList.last!.latitude)!;
          lng = (_addressList.last == null
              ? "0.0"
              : _addressList.last!.longitude)!;
        }
        Navigator.of(context)
            .push(
              MaterialPageRoute(
                builder: (context) =>
                    AddressFormPage(formAction: AddressFormAction.add),
              ),
            )
            .then((val) async {
              if (val != null) {
                // Navigator.pop(context, "Added");
                await getUserAddress();
              }
            });
      },
      child: Container(
        height: 60,
        width: 360,
        margin: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: AppColor.primaryColor,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(4, 3),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 15),
          child: Text(
            '+ Add Address',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
