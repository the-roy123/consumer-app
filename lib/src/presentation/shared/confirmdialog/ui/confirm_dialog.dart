import 'package:dailymoo/src/presentation/features/address/controller/address.dart';
import 'package:flutter/material.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:velocity_x/velocity_x.dart';

import 'package:dailymoo/src/core/app_color.dart';

class Confirmdialog extends StatefulWidget {
  final String adid;
  final AddressController? addressController;

  const Confirmdialog(
      {Key? key, required this.adid, required this.addressController})
      : super(key: key);
  @override
  _ConfirmdialogState createState() => _ConfirmdialogState();
}

class _ConfirmdialogState extends State<Confirmdialog> {
  final ValueNotifier<bool> _isLoading = ValueNotifier<bool>(false);
  // RoundedLoadingButtonController _okayController =
  //     new RoundedLoadingButtonController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      // shape: RoundedRectangleBorder(
      //   borderRadius: BorderRadius.circular(
      //     15,
      //   ),
      // ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          10.heightBox,
          Text(
            "Are you sure you want to delete this address?",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black54),
          ),
          10.heightBox,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                style: TextButton.styleFrom(
                  minimumSize: Size(100, 40),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: BorderSide(
                      color: AppColor.darkText,
                      width: 1,
                      style: BorderStyle.solid,
                    ),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  "Cancel",
                  style: TextStyle(
                    color: AppColor.darkText,
                    fontSize: 16,
                  ),
                ),
              ),
              10.widthBox,
              // RoundedLoadingButton(
              //   elevation: 0,
              //   onPressed: () async {
              //     var result = await widget.addressController
              //         ?.deleteAddress(adid: widget.adid);
              //     if (result == "Deleted") {
              //       _okayController.reset();
              //       Navigator.of(context).pop("Deleted");
              //     } else {
              //       _okayController.error();
              //     }
              //   },
              //   height: 40,
              //   width: 100,
              //   color: Colors.orangeAccent,
              //   child: Text(
              //     "Okay",
              //     style: TextStyle(
              //       color: Colors.white,
              //       fontSize: 16,
              //     ),
              //   ),
              //   controller: _okayController,
              // ),
              ValueListenableBuilder<bool>(
                valueListenable: _isLoading,
                builder: (context, isLoading, _) {
                  return SizedBox(
                    height: 40,
                    width: 100,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: Colors.red,
                            // _okayController.currentState == ButtonState.error
                            //     ? Colors.red
                            //     : Colors.orangeAccent,
                        // shape: RoundedRectangleBorder(
                        //   borderRadius: BorderRadius.circular(30),
                        // ),
                          disabledBackgroundColor: Colors.orangeAccent,
            disabledForegroundColor: Colors.white,

                      ),
                      onPressed: isLoading
                          ? null
                          : () async {
                              _isLoading.value = true;
                              var result = await widget.addressController
                                  ?.deleteAddress(adid: widget.adid);
                              if (result == "Deleted") {
                                // _okayController.reset();
                                _isLoading.value = false;
                                Navigator.of(context).pop("Deleted");
                              } else {
                                // _okayController.error();
                                _isLoading.value = false;
                              }
                            },
                      child: isLoading
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Text(
                              "Okay",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                    ),
                  );
                },
              ),
            ],
          ),
          10.heightBox,
          (widget.addressController!.message.isNotEmpty)
              ? Text(
                  widget.addressController!.message,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColor.darkText),
                )
              : SizedBox(),
        ],
      ),
    );
  }
}
