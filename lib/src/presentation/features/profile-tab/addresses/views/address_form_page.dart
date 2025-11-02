import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/address_controller.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/widgets/address_app_bar.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/widgets/google_map.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class AddressFormPage extends StatefulWidget {
  final AddressFormAction formAction;
  final String? addressId;
  const AddressFormPage({super.key, required this.formAction, this.addressId});

  @override
  State<AddressFormPage> createState() => _AddressFormPageState();
}

class _AddressFormPageState extends State<AddressFormPage> {
  GoogleMapController? _controller;

  LatLng _currentPos = const LatLng(20.2961, 85.8245); // default
  double mapHeightRatio = 0.4; // start with 40% map height

  final houseCtrl = TextEditingController();
  final streetCtrl = TextEditingController();
  final landmarkCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AddressAppBar(
        onPlaceSelected: (lat, lng, desc) {
          _currentPos = LatLng(lat, lng);
          _controller?.animateCamera(CameraUpdate.newLatLngZoom(_currentPos, 17));
          setState(() {});
        },
        onBack: () => Navigator.pop(context),
      ),
      body: Column(
        children: [
          /// ✅ MAP AREA WITH RESIZE
          SizedBox(
            height: screenHeight * mapHeightRatio,
            child: Stack(
              children: [
                  AppGoogleMap(
                      currentPosition: _currentPos,
                      onMapCreated: (controller) => _controller = controller,
                      onMarkerDragEnd: (pos) {
                          setState(() => _currentPos = pos);
                      },
                  ),

                /// ✅ CURRENT LOCATION CHIP ON MAP
                Positioned(
                  bottom: 16,
                  right: 0,
                  left: 0,
                  child: Center(
                    child: GestureDetector(
                      onTap: () {
                        print("Use Current Location tapped");
                        // TODO: Add GPS logic here
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.green.withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.12),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            )
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.my_location, size: 18, color: Colors.white),
                            SizedBox(width: 6),
                            Text(
                              "Current Location",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// ✅ DRAG HANDLE TO RESIZE MAP
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onPanUpdate: (details) {
              setState(() {
                mapHeightRatio += details.delta.dy / screenHeight;
                mapHeightRatio = mapHeightRatio.clamp(0.25, 0.75);
              });
            },
            child: Container(
              height: 24,
              width: double.infinity,
              color: Colors.transparent,
              child: Center(
                child: Container(
                  width: 45,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
          ),

          /// ✅ ADDRESS FORM BELOW
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _input("House / Flat No.", houseCtrl),
                  const SizedBox(height: 12),
                  _input("Street / Area / Colony", streetCtrl),
                  const SizedBox(height: 12),
                  _input("Landmark (optional)", landmarkCtrl),
                  const SizedBox(height: 12),
                  _input("Phone No.", phoneCtrl, TextInputType.phone),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),

      /// ✅ SUBMIT BUTTON
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        color: Colors.white,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            minimumSize: const Size(double.infinity, 52),
          ),
          onPressed: () {
            Navigator.pop(context, {
              "lat": _currentPos.latitude,
              "lng": _currentPos.longitude,
              "house": houseCtrl.text,
              "street": streetCtrl.text,
              "landmark": landmarkCtrl.text,
              "phone": phoneCtrl.text,
            });
          },
          child: const Text("Add Address", style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }

  Widget _input(String hint, TextEditingController c, [TextInputType t = TextInputType.text]) {
    return TextField(
      controller: c,
      keyboardType: t,
      decoration: InputDecoration(
        labelText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
