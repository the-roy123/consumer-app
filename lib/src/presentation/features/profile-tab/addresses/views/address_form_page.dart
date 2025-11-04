import 'dart:async';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/core/models/region_check.model.dart';
import 'package:dailymoo/src/core/providers/region.provider.dart';
import 'package:dailymoo/src/core/services/Http.service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:provider/provider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart' as loc;
import 'package:shimmer/shimmer.dart';

import 'package:dailymoo/src/presentation/features/profile-tab/addresses/address_controller.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';


import 'package:dailymoo/src/core/providers/app.provider.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/widgets/address_app_bar.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/widgets/google_map.dart';
import 'package:dailymoo/src/core/app_color.dart';


class AddressFormPage extends StatefulWidget {
    AddressFormAction formAction;
    AddressFormPage({super.key, required this.formAction});

    @override
    State<AddressFormPage> createState() => _AddressFormPageState();
}

class _AddressFormPageState extends State<AddressFormPage> {
    bool _locationReady = false;
    bool _deniedForever = false;
    bool _loadingAddress = false;
    String _formattedAddress = '';
    LatLng? _currentPos;
    double mapHeightRatio = 0.45;
    Timer? _markerDebounce;

    bool _regionMatched = false;
    RegionCheckModel? _regionCheckData;
    bool get _canSubmit => _currentPos != null &&
                           houseCtrl.text.isNotEmpty &&
                           postalCodeCtrl.text.isNotEmpty &&
                           landmarkCtrl.text.isNotEmpty &&
                           _regionCheckData?.status == RegionCheckStatus.ok;

    final houseCtrl = TextEditingController();
    AddressTypes _addressType = AddressTypes.home;
    final landmarkCtrl = TextEditingController();
    final postalCodeCtrl = TextEditingController();

    final TextEditingController nameCtrl = TextEditingController();
    final TextEditingController phoneCtrl = TextEditingController();
    bool _personExpanded = false;
    GoogleMapController? mapController;
    final TextEditingController _searchCtrl = TextEditingController();

    Widget? _suggestionsWidget;

    @override
    void initState() {
        super.initState();
        _initLocation();
        _setDeliverTo();
    }
    

    @override
    void dispose() {
        _markerDebounce?.cancel();
        super.dispose();
    }


    Future<void> _setDeliverTo() async {
        final SharedPreferencesService sharedPref = getIt<SharedPreferencesService>();
        nameCtrl.text = (await sharedPref.getString(SpConstants.NAME)) ?? '';
        phoneCtrl.text = (await sharedPref.getString(SpConstants.CONTACT_NUMBER)) ?? '';
    }

    void _moveToNewLocation(LatLng pos) {
        mapController?.animateCamera(
            CameraUpdate.newLatLngZoom(pos, 18),
        );
  }

    //  Callback function when the marker position changes
    //  @param LatLng pos
    //  @returns Void
    Future<void> _onMarkerChange(LatLng pos) async {
        _currentPos = pos;
        _markerDebounce?.cancel();
        setState(() {_loadingAddress = true; _regionCheckData=null;});
        _markerDebounce = Timer(const Duration(milliseconds: 600), () async {
            List<Placemark> placemarks = await placemarkFromCoordinates(pos.latitude, pos.longitude);
            Placemark place = placemarks.first;
            postalCodeCtrl.text = place.postalCode!;
            await _checkRegion(pos);
            setState(() {
                _loadingAddress = false;
                _currentPos = LatLng(pos.latitude, pos.longitude);
                _formattedAddress = "${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.postalCode}";
            });
        });
    }

    Future<void> _checkRegion(LatLng pos) async {
        try {
            setState(() {_regionMatched=false;});
            final regionProvider = context.read<RegionProvider>();
            final http = HttpService();
            final regionCheck = await http.checkRegionFromLatLng(pos.latitude, pos.longitude, regionProvider.currentRegionName);
            setState(() {
                _regionCheckData = regionCheck;
                if (regionCheck.status == RegionCheckStatus.ok) {
                    _regionMatched = true;
                }
            });
        } catch (_) {}
    }

    Future<void> _switchRegion(String regionName) async {
        try {
            final regionProvider = context.read<RegionProvider>();
            regionProvider.setRegionName(regionName);
            await _onMarkerChange(_currentPos!);
            setState(() {
                _regionMatched = true;
            });
        } catch (_) {}
    }

    //  Callback function for setting startup location
    //  @param void
    //  @returns Void
    Future<void> _initLocation({bool moveCamera=false}) async {
        loc.Location location = loc.Location();
        bool serviceEnabled = await location.serviceEnabled();
        if (!serviceEnabled) {
            serviceEnabled = await location.requestService();
            if (!serviceEnabled) return;
        }
        loc.PermissionStatus permission = await location.hasPermission();
        if (permission == loc.PermissionStatus.denied) {
            permission = await location.requestPermission();
        }
        if (permission == loc.PermissionStatus.deniedForever) {
            setState(() {
                _deniedForever = true;
                _locationReady = false;
            });
            return;
        }

        if (permission == loc.PermissionStatus.granted
        || permission == loc.PermissionStatus.grantedLimited) {
            final locData = await location.getLocation();
            final pos = LatLng(locData.latitude!, locData.longitude!);
            if (moveCamera) {
                _moveToNewLocation(pos);
            }
            _onMarkerChange(pos);
            setState(() {
                _locationReady = true;
                _deniedForever = false;
            });
        }
    }


Widget _addressTypeSelector() {
  return Row(
    children: [
      _typeChip(AddressTypes.home, Icons.home_filled),
      const SizedBox(width: 8),
      _typeChip(AddressTypes.work, Icons.work),
      const SizedBox(width: 8),
      _typeChip(AddressTypes.other, Icons.location_city),
    ],
  );
}

Widget _typeChip(AddressTypes type, IconData icon) {
  final bool isSelected = _addressType == type;

  return GestureDetector(
    onTap: () => setState(() => _addressType = type),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? Colors.green.withAlpha(12) : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: isSelected ? Colors.green : Colors.transparent,
          width: 1.4,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: isSelected ? Colors.green : Colors.black54,
          ),
          const SizedBox(width: 6),
          Text(
            type.label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.green : Colors.black87,
            ),
          ),
        ],
      ),
    ),
  );
}

    Widget _shimmerField() {
  return Shimmer.fromColors(
    baseColor: Colors.grey.shade300,
    highlightColor: Colors.grey.shade100,
    child: Container(
      height: 48,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  );
}

    Widget _deliverToPersonBox() {
  return GestureDetector(
    onTap: () => setState(() => _personExpanded = !_personExpanded),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header Row
          Row(
            children: [
              const Icon(Icons.person, color: Colors.blue, size: 22),
              const SizedBox(width: 8),
              const Text(
                "Deliver to",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const Spacer(),
              Icon(
                _personExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                color: Colors.black54,
              )
            ],
          ),

          const SizedBox(height: 8),

          /// Collapsed View
          if (!_personExpanded) ...[
            Text(
              nameCtrl.text.isNotEmpty
                  ? nameCtrl.text
                  : "Tap to enter recipient name",
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
            const SizedBox(height: 4),
            Text(
              phoneCtrl.text.isNotEmpty
                  ? "Phone: ${phoneCtrl.text}"
                  : "Tap to enter phone number",
              style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
            ),
          ],

          /// Expanded Form Fields
          if (_personExpanded) ...[
            const SizedBox(height: 12),

            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(
                labelText: "Full Name",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "Phone Number",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ],
        ],
      ),
    ),
  );
}

    @override
    Widget build(BuildContext context) {
        final screenHeight = MediaQuery.of(context).size.height;
        return Scaffold(
            backgroundColor: Colors.white,
            resizeToAvoidBottomInset: true,
            appBar: AddressAppBar(
                searchController: _searchCtrl,
                onPlaceSelected: (lat, lng, desc) {
                    _onMarkerChange(LatLng(lat, lng));
                    mapController?.animateCamera(
                    CameraUpdate.newLatLngZoom(_currentPos!, 18),
                );
                _suggestionsWidget = null; 
                setState(() {});
            },
            onBack: () => Navigator.pop(context),
            onSuggestionsChanged: (w) {
                setState(() => _suggestionsWidget = w);
            },
        ),

      body: !_locationReady ? Loader() : Stack(
        children: [
          Column(
            children: [
              SizedBox(
                height: screenHeight * mapHeightRatio,
                child: Stack(
                  children: [
                    AppGoogleMap(
                      currentPosition: _currentPos!,
                      onMapCreated: (controller) => mapController = controller,
                      onMarkerDragEnd: _onMarkerChange,

  // when dragging map
  onCameraMove: (pos) {
    _currentPos = pos; // update live
    setState(() {});
  },

  // when map drag ends
  onCameraIdle: (pos) {
    _onMarkerChange(_currentPos!); // fetch address + region check
  },
                    ),

                    Positioned(
                      bottom: 16,
                      right: 0,
                      left: 0,
                      child: Center(
                        child: GestureDetector(
                          onTap: () { _initLocation(moveCamera: true); },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.85),
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.12),
                                  blurRadius: 6,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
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

              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onPanUpdate: (d) {
                  setState(() {
                    mapHeightRatio += d.delta.dy / screenHeight;
                    mapHeightRatio = mapHeightRatio.clamp(0.25, 0.70);
                  });
                },
                child: Container(
                  height: 24,
                  alignment: Alignment.center,
                  child: Container(
                    width: 45,
                    height: 6,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Align(
  alignment: Alignment.centerLeft,
  child: Text(
    "Your delivery location",
    style: TextStyle(
      fontSize: 16,
      color: AppColor.darkText,
      fontWeight: FontWeight.w600,
    ),
  ),
),
                      const SizedBox(height: 15),
                      _locationInfoBox(),
                      if (_regionMatched) const SizedBox(height: 12),
                      if (_regionMatched) _loadingAddress ? _shimmerField() : _input("House/Flat/Block No.", houseCtrl),
                      if (_regionMatched) const SizedBox(height: 12),
                      if (_regionMatched) _loadingAddress ? _shimmerField() : _input("Postal code.", postalCodeCtrl),
                      if (_regionMatched) const SizedBox(height: 12),
                      if (_regionMatched) _loadingAddress ? _shimmerField() : _input("Landmark.",landmarkCtrl),
                      if (_regionMatched) const SizedBox(height: 12),

                      if (_regionMatched) const SizedBox(height: 12),
                      if (_regionMatched) _deliverToPersonBox(),
                      if (_regionMatched) const SizedBox(height: 12),
                      if (_regionMatched) _addressTypeSelector()
                    ],
                  ),
                ),
              ),
            ],
          ),

          if (_suggestionsWidget != null)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _suggestionsWidget!,
            ),
        ],
      ),

      bottomNavigationBar: Container(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 25),
            decoration: BoxDecoration(
    color: Colors.white,
    boxShadow: [
      BoxShadow(
        color: Colors.black12, // subtle shadow
        blurRadius: 8,
        offset: Offset(0, -2), // shadow upward
      ),
    ],
    border: Border(
      top: BorderSide(
        color: Colors.grey.shade300,
        width: 1,
      ),
    ),
  ),
          child: SizedBox(
              height: 52,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: _canSubmit ? AppColor.primaryColor : Colors.grey.shade300,
                      elevation: _canSubmit ? 2 : 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                      ),
                  ),
                  onPressed: _canSubmit ? () {
                        print("✅ Submit address");
                  } : null,
                  child: Text(
                      "Add Address",
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: _canSubmit ? Colors.white : Colors.grey.shade600, // disabled text color
                      ),
                  )
              )
          ),
        ),
      );
  }


    Widget _locationInfoBox() {
        final regionProvider = context.read<RegionProvider>();
        Color? getStatusColor() {
            if (_regionCheckData?.status == RegionCheckStatus.mismatch) {
                return Colors.orange;
            } else if (_regionCheckData?.status == RegionCheckStatus.notFound) {
                return Colors.red;
            }
            return null; // OK or default
        }
        return Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                    Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                            Image.asset("assets/gps.png", width: 20, height: 28),
                            SizedBox(width: 10),
                            Expanded(
                                child: _loadingAddress ? Shimmer.fromColors(
                                    baseColor: Colors.grey.shade300,
                                    highlightColor: Colors.grey.shade100,
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                            Container(height: 14, width: double.infinity, color: Colors.white),
                                            SizedBox(height: 6),
                                            Container(height: 14, width: 180, color: Colors.white),
                                        ],
                                    ),
                                ) : Text(
                                    _formattedAddress,
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                        height: 1.3,
                                    ),
                                ),
                            ),
                        ],
                    ),
                    if (_regionCheckData != null && _regionCheckData?.status != RegionCheckStatus.ok)
                    const SizedBox(height: 10,),

                    if (_regionCheckData != null && _regionCheckData?.status != RegionCheckStatus.ok)
                    Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        decoration: BoxDecoration(
                            color: getStatusColor()?.withAlpha(12),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: getStatusColor()!, width: 1.2),
                        ),
                        child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                Expanded(child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                        Text(
                                            _regionCheckData?.status == RegionCheckStatus.mismatch ?
                                            'Your home region is ${regionProvider.currentRegionName}, but your nearest delivery region is ${_regionCheckData?.region}.'
                                            :  _regionCheckData?.message ?? 'Your location is not serviceable.',
                                            softWrap: true,
                                            style: TextStyle(
                                                height: 1.35,
                                                fontSize: 13.5,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black87
                                            )
                                        ),
                                        if(RegionCheckStatus.mismatch == _regionCheckData?.status) const SizedBox(height: 6),
                                        if(RegionCheckStatus.mismatch == _regionCheckData?.status)  GestureDetector(
                                            onTap: () => _switchRegion(_regionCheckData!.region!),
                                            child: Text(
                                                'Switch home region to ${_regionCheckData!.region}',
                                                style: const TextStyle(
                                                    fontSize: 13.5,
                                                    fontWeight: FontWeight.w700,
                                                    color: Colors.orange,
                                                    decoration: TextDecoration.underline,
                                                ),
                                            ),
                                        ),
                                    ],
                                ))
                            ],
                        ),
                    ),
                ],
            )
        );
    }


  Widget _input(String hint, TextEditingController ctrl, [TextInputType t = TextInputType.text]) {
    return TextField(
      controller: ctrl,
      keyboardType: t,
      decoration: InputDecoration(
        labelText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }


}



class ShimmerText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade400,
      highlightColor: Colors.white,
      child: Text(
        "Loading...",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.grey.shade400,
        ),
      ),
    );
  }
}