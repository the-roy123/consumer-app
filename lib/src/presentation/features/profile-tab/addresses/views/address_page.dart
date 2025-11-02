import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/address_controller.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/material.dart';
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
