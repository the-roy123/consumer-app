import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/util.dart';
import 'package:dailymoo/src/presentation/features/address/controller/address.dart';
import 'package:flutter/material.dart';
// import 'package:google_maps_place_picker_mb/google_maps_place_picker.dart';
import 'package:provider/provider.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:velocity_x/velocity_x.dart';

class AddressFormScreen extends StatefulWidget {
  final int len;
  // final PickResult result;
  final String? area;
  final String? sub;

  const AddressFormScreen({
    Key? key,
    required this.len,
    // required this.result,
    this.area,
    this.sub,
  }) : super(key: key);
  @override
  _AddressFormScreenState createState() => _AddressFormScreenState();
}

class _AddressFormScreenState extends State<AddressFormScreen> {
  final formKey = GlobalKey<FormState>();
  TextEditingController addressTextEditingController = TextEditingController();
  TextEditingController regionTextController = TextEditingController();
  TextEditingController pinCodeTextController = TextEditingController();
  TextEditingController landmarkTextEditingController = TextEditingController();
  TextEditingController cnoTextEditingController = TextEditingController();
  TextEditingController cnameTextEditingController = TextEditingController();
  RoundedLoadingButtonController _buttonController =
      RoundedLoadingButtonController();
  bool someOneElse = false;

  String _selectedRegion = 'Select Region';

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      context.read<AddressController>().updateLen(widget.len);
      context.read<AddressController>().initRegion();
      // context.read<AddressController>().updatePickResult(widget.result);
      context.read<AddressController>().fetchRegions();
    });

    // var pin = widget.result.addressComponents!.last.longName;
    // if (Utils.isInteger(pin.toString())) {
    //   pinCodeTextController.text = pin.toString();
    // } else {
    //   pinCodeTextController.text = '';
    // }
    super.initState();
  }

  @override
  void dispose() {
    _selectedRegion = 'Select Region';
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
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
                child: Consumer<AddressController>(
                  builder: (context, controller, child) =>
                      SingleChildScrollView(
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
                              "${widget.sub}, ${widget.area}",
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColor.darkText,
                              ),
                            ),
                          ],
                        ),
                        10.heightBox,
                        Container(
                          color: Colors.grey.shade400,
                          height: 1,
                          width: double.infinity,
                        ),
                        10.heightBox,
                        _entryField(
                          title: "House/ Flat/ Block No.",
                          textEditingController: addressTextEditingController,
                          validator: (value) =>
                              value.isEmptyOrNull ? "It can't be empty" : null,
                        ),
                        10.heightBox,
                        DropdownButtonFormField(
                          hint: Text('Select Region'),
                          items: controller.regions.map((String region) {
                            return DropdownMenuItem<String>(
                              value: region,
                              child: Text(region),
                            );
                          }).toList(),
                          value:
                              _selectedRegion.isEmpty ? null : _selectedRegion,
                          validator: (String? value) {
                            if (value == null ||
                                value.isEmpty ||
                                (widget.sub != value && widget.area != value)) {
                              return 'Select a valid region matching the location.';
                            }
                            return null;
                          },
                          onChanged: (_newRegion) {
                            setState(() {
                              _selectedRegion = _newRegion.toString();
                            });
                          },
                        ),
                        10.heightBox,
                        _entryField(
                            title: "Pin Code",
                            inputType: TextInputType.number,
                            textEditingController: pinCodeTextController,
                            validator: (value) {
                              if (!value.isEmptyOrNull) {
                                if (Utils.isInteger(value) &&
                                    value?.length == 6) {
                                  return null;
                                } else {
                                  return 'Enter valid pin code';
                                }
                              } else {
                                return "It can't be empty";
                              }
                            }),
                        10.heightBox,
                        _entryField(
                          title: "Landmark",
                          textEditingController: landmarkTextEditingController,
                          validator: (value) =>
                              value.isEmptyOrNull ? "It can't be empty" : null,
                        ),
                        10.heightBox,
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
                            // Expanded(
                            //   child: _picker(
                            //       0, LABEL.HOME, Icons.home, controller),
                            // ),
                            // Expanded(
                            //   child: _picker(
                            //       1, LABEL.WORK, Icons.apartment, controller),
                            // ),
                            // Expanded(
                            //   child: _picker(2, LABEL.OTHERS, Icons.location_on,
                            //       controller),
                            // )
                          ],
                        ),
                        10.heightBox,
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
                              fontSize: 16,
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
                                    validator: (value) => value!.isEmpty
                                        ? "It can't be empty"
                                        : null,
                                  ),
                                  _entryField(
                                      title: "Contact No.",
                                      textEditingController:
                                          cnoTextEditingController,
                                      validator: (value) => value!.length != 10
                                          ? "Enter valid number"
                                          : null),
                                  10.heightBox,
                                ],
                              )
                            : SizedBox(),
                        20.heightBox,
                        // _button(controller.pickResult!, controller),
                      ],
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  final ValueNotifier<bool> _isLoading = ValueNotifier<bool>(false);
  // Widget _button(PickResult result, AddressController controller) {
  //   return Column(
  //     children: [
  //       // RoundedLoadingButton(
  //       //   height: 60,
  //       //   width: 300,
  //       //   color: AppColor.primaryColor,
  //       //   onPressed: () async {
  //       //     if (formKey.currentState!.validate()) {
  //       //       List<String> list = result.formattedAddress!.split(", ");
  //       //       await controller
  //       //           .saveAddress(
  //       //         address: addressTextEditingController.text,
  //       //         landmark: landmarkTextEditingController.text,
  //       //         label: controller.label,
  //       //         latitude: result.geometry!.location.lat.toString(),
  //       //         longitude: result.geometry!.location.lng.toString(),
  //       //         google: result.formattedAddress == null
  //       //             ? ""
  //       //             : result.formattedAddress!,
  //       //         pincode: pinCodeTextController.text,
  //       //         deliverCno: cnoTextEditingController.text,
  //       //         deliverTo: cnameTextEditingController.text,
  //       //         region: _selectedRegion,
  //       //         area: (controller.len >= 4)
  //       //             ? list[controller.len - 4]
  //       //             : (controller.len >= 3)
  //       //                 ? list[controller.len - 3]
  //       //                 : (controller.len >= 2)
  //       //                     ? list[controller.len - 2]
  //       //                     : list[controller.len - 1],
  //       //         subarea: (controller.len >= 5)
  //       //             ? list[controller.len - 5]
  //       //             : (controller.len >= 4)
  //       //                 ? list[controller.len - 4]
  //       //                 : (controller.len >= 3)
  //       //                     ? list[controller.len - 3]
  //       //                     : (controller.len >= 2)
  //       //                         ? list[controller.len - 2]
  //       //                         : list[controller.len - 1],
  //       //         len: controller.len,
  //       //       )
  //       //           .then((value) {
  //       //         if (value) {
  //       //           _buttonController.success();
  //       //           Navigator.of(context).pop("Added");
  //       //         } else {
  //       //           Navigator.pop(context);
  //       //         }
  //       //       });
  //       //     } else {
  //       //       _buttonController.reset();
  //       //     }
  //       //   },
  //       //   controller: _buttonController,
  //       //   child: Center(
  //       //     child: Text(
  //       //       "Add Address",
  //       //       style: TextStyle(
  //       //         color: Colors.white,
  //       //         fontSize: 18,
  //       //       ),
  //       //     ),
  //       //   ),
  //       // ),
  //       Center(
  //         child: ValueListenableBuilder<bool>(
  //           valueListenable: _isLoading,
  //           builder: (context, isLoading, _) {
  //             return SizedBox(
  //               height: 60,
  //               width: 300,
  //               child: ElevatedButton(
  //                 style: ElevatedButton.styleFrom(
  //                   backgroundColor: AppColor.primaryColor,
  //                   shape: RoundedRectangleBorder(
  //                     borderRadius: BorderRadius.circular(30),
  //                   ),
  //                   disabledBackgroundColor: AppColor.primaryColor,
  //                   disabledForegroundColor: Colors.white,
  //                 ),
  //                 onPressed: isLoading
  //                     ? null
  //                     : () async {
  //                         if (formKey.currentState!.validate()) {
  //                           _isLoading.value = true;
  //                           List<String> list =
  //                               result.formattedAddress!.split(", ");
  //                           try {
  //                             bool value = await controller.saveAddress(
  //                               address: addressTextEditingController.text,
  //                               landmark: landmarkTextEditingController.text,
  //                               label: controller.label,
  //                               latitude:
  //                                   result.geometry!.location.lat.toString(),
  //                               longitude:
  //                                   result.geometry!.location.lng.toString(),
  //                               google: result.formattedAddress == null
  //                                   ? ""
  //                                   : result.formattedAddress!,
  //                               pincode: pinCodeTextController.text,
  //                               deliverCno: cnoTextEditingController.text,
  //                               deliverTo: cnameTextEditingController.text,
  //                               region: _selectedRegion,
  //                               area: (controller.len >= 4)
  //                                   ? list[controller.len - 4]
  //                                   : (controller.len >= 3)
  //                                       ? list[controller.len - 3]
  //                                       : (controller.len >= 2)
  //                                           ? list[controller.len - 2]
  //                                           : list[controller.len - 1],
  //                               subarea: (controller.len >= 5)
  //                                   ? list[controller.len - 5]
  //                                   : (controller.len >= 4)
  //                                       ? list[controller.len - 4]
  //                                       : (controller.len >= 3)
  //                                           ? list[controller.len - 3]
  //                                           : (controller.len >= 2)
  //                                               ? list[controller.len - 2]
  //                                               : list[controller.len - 1],
  //                               len: controller.len,
  //                             );
          
  //                             if (value) {
  //                               Navigator.of(context).pop("Added");
  //                             } else {
  //                               Navigator.pop(context);
  //                             }
  //                           } finally {
  //                             _isLoading.value = false;
  //                           }
  //                         }
  //                       },
  //                 child: Center(
  //                   child: isLoading
  //                       ? SizedBox(
  //                           width: 24,
  //                           height: 24,
  //                           child: CircularProgressIndicator(
  //                             strokeWidth: 2,
  //                             valueColor:
  //                                 AlwaysStoppedAnimation<Color>(Colors.white),
  //                           ),
  //                         )
  //                       : Text(
  //                           "Add Address",
  //                           style: TextStyle(
  //                             color: Colors.white,
  //                             fontSize: 18,
  //                           ),
  //                         ),
  //                 ),
  //               ),
  //             );
  //           },
  //         ),
  //       ),
  //       10.heightBox,
  //     ],
  //   );
  // }

  // Widget _picker(
  //     int index, LABEL label, IconData icons, AddressController controller) {
  //   return GestureDetector(
  //     onTap: () {
  //       controller.updateEnLabel(label);
  //       controller.changeValue(index);
  //     },
  //     child: ListTile(
  //       leading: Icon(
  //         icons,
  //         color: (controller.enlabel == label)
  //             ? AppColor.primaryColor
  //             : Colors.grey.shade400,
  //       ),
  //       title: Text(
  //         controller.labelList[index],
  //         style: TextStyle(
  //           color: (controller.enlabel == label)
  //               ? AppColor.primaryColor
  //               : Colors.grey.shade400,
  //           fontSize: 12,
  //         ),
  //       ),
  //       contentPadding: EdgeInsets.zero,
  //     ),
  //   );
  // }

  Widget _entryField({
    String? title,
    TextEditingController? textEditingController,
    Function(String)? onChanged,
    Function()? onTap,
    String? Function(String?)? validator,
    TextInputType? inputType = TextInputType.text,
  }) {
    return TextFormField(
      onTap: () => onTap,
      onChanged: onChanged,
      controller: textEditingController,
      validator: validator,
      keyboardType: inputType,
      maxLength: 100,
      buildCounter: (context,
              {required currentLength, required isFocused, maxLength}) =>
          SizedBox(),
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