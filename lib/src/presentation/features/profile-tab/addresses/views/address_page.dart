import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/address_controller.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/views/address_form_page.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:provider/provider.dart';

class AddressPage extends StatefulWidget {
    const AddressPage({super.key});

    @override
    State<AddressPage> createState() => _AddressPageState();
}

class _AddressPageState extends State<AddressPage> {

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            body: Container(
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
                            return controller.appState == AppState.Busy ? Loader() : Stack(children: [
                                ListView(
                                    shrinkWrap: true,
                                    children: [
                                        PageHeader(
                                            shouldPop: true,
                                            subHeader: 'my',
                                            header: 'Addresses',
                                        ),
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
                                                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (Context) => AddressFormPage(formAction:AddressFormAction.add))),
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
                                                )
                                            ),
                                        ),
                                    ]
                                )
                            ],);
                        },
                    ),
                ),
            ),
        );
    }
}
