import 'dart:convert';

import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/util.dart';
import 'package:dailymoo/src/infrastructure/models/address_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:velocity_x/velocity_x.dart';

enum LABEL { HOME, WORK, OTHERS }

class EditAddress extends StatefulWidget {
  final Address address;
  final String adid;

  const EditAddress({Key? key, required this.address, required this.adid})
      : super(key: key);

  @override
  _EditAddressState createState() => _EditAddressState();
}

class _EditAddressState extends State<EditAddress> {
  Address? _address;
  final formKey = GlobalKey<FormState>();
  TextEditingController addressTextEditingController =
      new TextEditingController();
  TextEditingController landmarkTextEditingController =
      new TextEditingController();
  TextEditingController cnoTextEditingController = new TextEditingController();
  TextEditingController cnameTextEditingController =
      new TextEditingController();
  TextEditingController pincodeTextController = TextEditingController();
  LABEL _label = LABEL.HOME;
  String label = "Home";
  List<String> labelList = ["Home", "Work", "Other"];
  // RoundedLoadingButtonController _buttonController =
  //     new RoundedLoadingButtonController();
  bool someOneElse = false;

  @override
  void initState() {
    super.initState();
    _address = widget.address;
    addressTextEditingController.text = _address!.address!;
    landmarkTextEditingController.text = _address!.landmark!;
    cnoTextEditingController.text = _address!.deliverCno!;
    cnameTextEditingController.text = _address!.deliverTo!;
    pincodeTextController.text = _address!.pincode ?? '';
    if (_address!.label == "Home") {
      _label = LABEL.HOME;
    } else if (_address!.label == "Work") {
      _label = LABEL.WORK;
    } else {
      _label = LABEL.OTHERS;
    }
  }

  String? addressValidator(String val) {
    if (val.isEmpty) return "It can't be empty";
    return null;
  }

  String? noValidator(String val) {
    if (val.length != 10) return "Enter valid number";
    return null;
  }

  editAddress(BuildContext context) async {
    SharedPreferences _sharedpref = await SharedPreferences.getInstance();
    String at = _sharedpref.getString('at') ?? "";
    String v = _sharedpref.getString('appVer') ?? "";

    Map<String, dynamic> body = {
      'access_token': at,
      'v': v,
      'adid': widget.adid,
      'address': addressTextEditingController.text,
      'landmark': landmarkTextEditingController.text,
      'label': label,
      'deliver_cno': cnoTextEditingController.text,
      'deliver_to': cnameTextEditingController.text,
      'pincode': pincodeTextController.text,
    };

    Response response = await post(
      Uri.parse(ApiService.EDIT_ADDRESS),
      body: body,
    );

    Map<String, dynamic> responseMap = jsonDecode(response.body);
    if (responseMap["ResponseCode"] == 200) {
      // CleverTapPlugin.recordEvent("Address Editted", body);
      // _buttonController.success();
      Fluttertoast.showToast(msg: responseMap["ResponseMsg"]);
      Navigator.of(context).pop("Added");
    } else {
      Fluttertoast.showToast(msg: responseMap["ResponseMsg"]);
      Navigator.pop(context);
    }
  }

  changeValue(int val) {
    setState(() {
      label = labelList[val];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  child: Text(
                    "Enter address details",
                    style: TextStyle(
                      color: AppColor.darkText,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                MaterialButton(
                  color: Colors.grey.shade200,
                  shape: CircleBorder(),
                  child: Icon(
                    Icons.close,
                    color: Colors.grey.shade600,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                )
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Your location",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          color: AppColor.primaryColor,
                        ),
                        Text(
                          "${_address!.subarea}, ${_address!.area}",
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColor.darkText,
                          ),
                        ),
                      ],
                    ),
                    _padding(),
                    Container(
                      color: Colors.grey.shade400,
                      height: 1,
                      width: double.infinity,
                    ),
                    _padding(),
                    _entryField(
                      title: "House/ Flat/ Block No.",
                      textEditingController: addressTextEditingController,
                    ),
                    _padding(),
                    _entryField(
                      title: "Landmark",
                      textEditingController: landmarkTextEditingController,
                    ),
                    _padding(),
                    _entryField(
                        enabled: false,
                        title: 'Pincode',
                        textEditingController: pincodeTextController,
                        inputType: TextInputType.number,
                        validator: (value) {
                          if (!value.isEmptyOrNull) {
                            if (Utils.isInteger(value) && value?.length == 6) {
                              return null;
                            } else {
                              return 'Enter valid pin code';
                            }
                          } else {
                            return "It can't be empty";
                          }
                        }),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Save address as",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: _picker(0, LABEL.HOME, Icons.home),
                        ),
                        Expanded(
                          child: _picker(1, LABEL.WORK, Icons.apartment),
                        ),
                        Expanded(
                          child: _picker(2, LABEL.OTHERS, Icons.location_on),
                        )
                      ],
                    ),
                    _padding(),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          someOneElse = !someOneElse;
                        });
                      },
                      child: Text(
                        someOneElse
                            ? "Deliver to you? (Click here)"
                            : "Deliver to someone else? (Click here)",
                        style: TextStyle(
                          fontSize: 15,
                          color: AppColor.darkText,
                        ),
                      ),
                    ),
                    someOneElse
                        ? Column(
                            children: [
                              _entryField(
                                title: "Name",
                                textEditingController:
                                    cnameTextEditingController,
                              ),
                              _entryField(
                                title: "Contact No.",
                                textEditingController: cnoTextEditingController,
                              ),
                              _padding(),
                            ],
                          )
                        : SizedBox(),
                    _padding(),
                    _padding(),
                    _button(context),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  final ValueNotifier<bool> _isLoading = ValueNotifier<bool>(false);
  Widget _button(BuildContext context) {
    return Column(
      children: [
        // RoundedLoadingButton(
        //   height: 60,
        //   width: 300,
        //   color: AppColor.primaryColor,
        //   onPressed: () {
        //     // if (dropdownList.isNotEmpty) {
        //     if (formKey.currentState!.validate()) {
        //       //_buttonController.reset();
        //       editAddress(context);
        //     } else {
        //       _buttonController.reset();
        //     }
        //     // } else {
        //     //   Navigator.of(context).pushReplacement(
        //     //     MaterialPageRoute(
        //     //       builder: (context) => AddAdress(
        //     //         chosenAreas: chosenAreas,
        //     //         chosenSubAreas: chosenSubAreas,
        //     //         cityName: cityName,
        //     //         cityMap: cityMap,
        //     //       ),
        //     //     ),
        //     //   );
        //     //   _buttonController.reset();
        //     // }
        //   },
        //   controller: _buttonController,
        //   child: Center(
        //     child: Text(
        //       "Save address",
        //       style: TextStyle(
        //         color: Colors.white,
        //         fontSize: 18,
        //       ),
        //     ),
        //   ),
        // ),

        ValueListenableBuilder<bool>(
          valueListenable: _isLoading,
          builder: (context, isLoading, _) {
            return SizedBox(
              height: 60,
              width: 400,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                    disabledBackgroundColor: AppColor.primaryColor,
            disabledForegroundColor: Colors.white,
                ),
                onPressed: isLoading
                    ? null
                    : () async {
                        if (formKey.currentState!.validate()) {
                          _isLoading.value = true;
                          try {
                            await editAddress(context);
                          } finally {
                            _isLoading.value = false;
                          }
                        } else {
                          _isLoading.value = false;
                        }
                      },
                child: Center(
                  child: isLoading
                      ? SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : Text(
                          "Save address",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
                ),
              ),
            );
          },
        ),
        _padding(),
      ],
    );
  }

  Widget _picker(int index, LABEL label, IconData icons) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _label = label;
        });
        changeValue(index);
      },
      child: ListTile(
        minLeadingWidth: 20,
        leading: Icon(
          icons,
          color:
              (_label == label) ? AppColor.primaryColor : Colors.grey.shade400,
        ),
        title: Text(
          labelList[index],
          style: TextStyle(
            color: (_label == label)
                ? AppColor.primaryColor
                : Colors.grey.shade400,
            fontSize: 12,
          ),
        ),
        contentPadding: EdgeInsets.zero,
      ),
    );
  }

  Widget _padding() {
    return SizedBox(
      height: 10,
    );
  }

  Widget _entryField(
      {String? title,
      TextEditingController? textEditingController,
      String? Function(String?)? validator,
      TextInputType? inputType,
      bool? enabled}) {
    return TextFormField(
      enabled: enabled,
      controller: textEditingController,
      keyboardType: inputType ?? TextInputType.text,
      validator:
          validator ?? (value) => value!.isEmpty ? "It can't be empty" : null,
      decoration: InputDecoration(
        hintText: title,
        hintStyle: TextStyle(
          fontSize: 14,
          color: Colors.grey.shade700,
        ),
      ),
    );
  }
}
