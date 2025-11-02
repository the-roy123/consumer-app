import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/presentation/features/address/controller/address.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';

import 'widgets/addressbody.dart';

class AddressScreen extends StatefulWidget {
  @override
  _AddressScreenState createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  @override
  void initState() {
    super.initState();
    //CleverTapPlugin.recordScreenView("Address Screen");
    Future.delayed(Duration.zero, () {
      context.read<AddressController>().initValue();
      context.read<AddressController>().getAddress(pid: "1");
    });
  }

  @override
  Widget build(BuildContext context) {
    //ScreenUtil.init(context, width: 480, height: 1040, allowFontScaling: true);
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
            child: Consumer<AddressController>(
              builder: (context, controller, child) {
                return (controller.appState == AppState.Busy)
                    ? Loader()
                    : AddressBody(controller: controller);
              },
            ),
          ),
        ),
      ),
    );
  }

}
