import 'dart:async';

import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/models/address.model.dart';
import 'package:dailymoo/src/core/models/region_check.model.dart';
import 'package:dailymoo/src/core/providers/region.provider.dart';
import 'package:dailymoo/src/core/services/Http.service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/core/services/toast_services.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/address_controller.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/widgets/address_app_bar.dart';
import 'package:dailymoo/src/presentation/features/profile-tab/addresses/widgets/google_map.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart' as loc;
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class AddressFormPage extends StatefulWidget {
  final AddressFormAction formAction;
  AddressModel? addressData;
  AddressFormPage({super.key, required this.formAction, this.addressData});

  @override
  State<AddressFormPage> createState() => _AddressFormPageState();
}

class _AddressFormPageState extends State<AddressFormPage> {
  final _formKey = GlobalKey<FormState>();

  final ToastService _toastService = getIt<ToastService>();

  final houseCtrl = TextEditingController();
  final postalCodeCtrl = TextEditingController();
  final landmarkCtrl = TextEditingController();
  final nameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final TextEditingController _searchCtrl = TextEditingController();

  final FocusNode houseFocus = FocusNode();
  final FocusNode postalFocus = FocusNode();
  final FocusNode landmarkFocus = FocusNode();
  final FocusNode phoneFocus = FocusNode();

  bool _locationReady = false;
  bool _loadingAddress = false;
  String _formattedAddress = '';
  LatLng? _currentPos;
  double mapHeightRatio = 0.45;
  Timer? _markerDebounce;

  bool _regionMatched = false;
  RegionCheckModel? _regionCheckData;
  AddressTypes _addressType = AddressTypes.home;

  GoogleMapController? mapController;
  Widget? _suggestionsWidget;
  bool _personExpanded = false;

  bool get _canSubmit =>
      _currentPos != null &&
      houseCtrl.text.isNotEmpty &&
      postalCodeCtrl.text.isNotEmpty &&
      landmarkCtrl.text.isNotEmpty &&
      _regionCheckData?.status == RegionCheckStatus.ok;

  @override
  void initState() {
    super.initState();
    if (widget.addressData != null) {
      _currentPos = LatLng(
        double.parse(widget.addressData!.latitude),
        double.parse(widget.addressData!.longitude),
      );
      houseCtrl.text = widget.addressData!.houseNo;
      landmarkCtrl.text = widget.addressData!.landmark;
      phoneCtrl.text = widget.addressData!.deliverCno;
      nameCtrl.text = widget.addressData!.deliverTo;
      postalCodeCtrl.text = widget.addressData!.pincode;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _onMarkerChange(_currentPos!);
        setState(() => _locationReady = true);
      });
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) => _initLocation());
      _setDeliverTo();
    }
  }

  @override
  void dispose() {
    _markerDebounce?.cancel();
    houseFocus.dispose();
    postalFocus.dispose();
    landmarkFocus.dispose();
    phoneFocus.dispose();
    super.dispose();
  }

  Future<void> _setDeliverTo() async {
    final SharedPreferencesService sharedPref =
        getIt<SharedPreferencesService>();
    nameCtrl.text = (await sharedPref.getString(SpConstants.NAME)) ?? '';
    phoneCtrl.text =
        (await sharedPref.getString(SpConstants.CONTACT_NUMBER)) ?? '';
  }

  void _moveToNewLocation(LatLng pos) {
    mapController?.animateCamera(CameraUpdate.newLatLngZoom(pos, 18));
  }

  Future<void> _onMarkerChange(LatLng pos) async {
    _currentPos = pos;
    _markerDebounce?.cancel();
    setState(() {
      _loadingAddress = true;
      _regionCheckData = null;
    });
    _markerDebounce = Timer(const Duration(milliseconds: 600), () async {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        pos.latitude,
        pos.longitude,
      );
      Placemark place = placemarks.first;
      postalCodeCtrl.text = place.postalCode ?? "";
      await _checkRegion(pos);
      setState(() {
        _loadingAddress = false;
        _currentPos = LatLng(pos.latitude, pos.longitude);
        _formattedAddress =
            "${place.locality}, ${place.administrativeArea}, ${place.postalCode}";
      });
    });
  }

  void showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(12),
      ),
    );
  }

  Future<void> addNewAddress() async {
    if (_currentPos?.latitude == null || _currentPos?.longitude == null) {
      String msg =
          'We are not able to get your location. Please try again with marker.';
      _toastService.showToast(message: msg, duration: 5);
      return;
    }

    _toastService.showLoading();
    String latitude = _currentPos!.latitude.toString();
    String longitude = _currentPos!.longitude.toString();
    String pincode = postalCodeCtrl.text;
    String landmark = landmarkCtrl.text;
    String houseNo = houseCtrl.text;
    String deliverTo = nameCtrl.text;
    String deliverCno = phoneCtrl.text;
    String label = _addressType.label;
    final regionProvider = context.read<RegionProvider>();
    String region = regionProvider.currentRegionName;

    AddressModel addr = AddressModel(
      houseNo: houseNo,
      latitude: latitude,
      longitude: longitude,
      landmark: landmark,
      deliverTo: deliverTo,
      deliverCno: deliverCno,
      label: label,
      pincode: pincode,
      region: region,
    );
    final http = HttpService();
    try {
      await http.addNewAddress(addr);
      String msg = 'Address added successfully.';
      _toastService.showToast(message: msg, duration: 5);

      _toastService.closeAllLoading();
      Navigator.pop(context, true);
    } catch (e) {
      print('%%%%%%%%%%error=${e}');

      String msg = 'Something went wrong.';
      _toastService.showToast(message: msg, duration: 5);

      _toastService.closeAllLoading();
    }
  }

  Future<void> editAddress() async {
    if (_currentPos?.latitude == null || _currentPos?.longitude == null) {
      String msg =
          'We are not able to get your location. Please try again with marker.';
      _toastService.showToast(message: msg, duration: 5);
      return;
    }

    _toastService.showLoading();
    String latitude = _currentPos!.latitude.toString();
    String longitude = _currentPos!.longitude.toString();
    String pincode = postalCodeCtrl.text;
    String landmark = landmarkCtrl.text;
    String houseNo = houseCtrl.text;
    String deliverTo = nameCtrl.text;
    String deliverCno = phoneCtrl.text;
    String label = _addressType.label;
    final regionProvider = context.read<RegionProvider>();
    String region = regionProvider.currentRegionName;

    AddressModel addr = AddressModel(
      id: widget!.addressData!.id,
      houseNo: houseNo,
      latitude: latitude,
      longitude: longitude,
      landmark: landmark,
      deliverTo: deliverTo,
      deliverCno: deliverCno,
      label: label,
      pincode: pincode,
      region: region,
    );
    final http = HttpService();
    try {
      await http.editAddress(addr);
      String msg = 'Address saved successfully.';
      _toastService.showToast(message: msg, duration: 5);

      _toastService.closeAllLoading();
      Navigator.pop(context, true);
    } catch (e) {
      String msg = 'Something went wrong.';
      _toastService.showToast(message: msg, duration: 5);

      _toastService.closeAllLoading();
    }
  }

  Future<void> _checkRegion(LatLng pos) async {
    try {
      setState(() => _regionMatched = false);
      SharedPreferencesService pref = getIt<SharedPreferencesService>();
      final region = (await pref.getString(SpConstants.ADDRESS) ?? '');
      print('#####################lat= ${pos.latitude}');
      print('#####################lat= ${pos.longitude}');
      final http = HttpService();
      final regionCheck = await http.checkRegionFromLatLng(
        pos.latitude,
        pos.longitude,
        region.toString(),
      );
      setState(() {
        _regionCheckData = regionCheck;
        if (regionCheck.status == RegionCheckStatus.ok) _regionMatched = true;
      });
    } catch (e) {
      print('%%%%%%%%%%%%%%%%%%%Error=${e}');
    }
  }

  Future<void> _switchRegion(String regionName) async {
    final regionProvider = context.read<RegionProvider>();
    regionProvider.setRegionName(regionName);
    await _onMarkerChange(_currentPos!);
    setState(() => _regionMatched = true);
  }

  Future<void> _initLocation({bool moveCamera = false}) async {
    loc.Location location = loc.Location();
    bool serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) serviceEnabled = await location.requestService();
    if (!serviceEnabled) return;

    loc.PermissionStatus permission = await location.hasPermission();

    if (permission == loc.PermissionStatus.denied) {
      permission = await location.requestPermission();
    }
    if (permission == loc.PermissionStatus.deniedForever) {
      setState(() => _locationReady = false);
      return;
    }

    if (permission == loc.PermissionStatus.granted) {
      final data = await location.getLocation();
      final pos = LatLng(data.latitude!, data.longitude!);
      if (moveCamera) _moveToNewLocation(pos);
      _onMarkerChange(pos);
      setState(() => _locationReady = true);
    }
  }

  Widget _input(
    String hint,
    TextEditingController ctrl,
    FocusNode focusNode,
    FocusNode? nextFocus, [
    TextInputType t = TextInputType.text,
  ]) {
    return TextFormField(
      controller: ctrl,
      focusNode: focusNode,
      keyboardType: t,
      textInputAction: nextFocus == null
          ? TextInputAction.done
          : TextInputAction.next,
      validator: (value) {
        if (value == null || value.trim().isEmpty) return "$hint is required";
        return null;
      },
      style: const TextStyle(
        fontSize: 14, // 👈 reduce input text size
      ),
      decoration: InputDecoration(
        labelText: hint,
        labelStyle: const TextStyle(
          fontSize: 13, // 👈 reduce label size
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 10, // 👈 reduce height
          horizontal: 12,
        ),
      ),
      onFieldSubmitted: (_) {
        if (nextFocus != null) {
          FocusScope.of(context).requestFocus(nextFocus);
        } else {
          FocusScope.of(context).unfocus();
        }
      },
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
        onPlaceSelected: (lat, lng, desc) async {
          final newPos = LatLng(lat, lng);
          await _onMarkerChange(
            newPos,
          ); // wait till _currentPos & address update
          await mapController?.animateCamera(
            CameraUpdate.newLatLngZoom(newPos, 18),
          );
          _suggestionsWidget = null;
          setState(() {
            _currentPos = newPos; // ensure map + marker rebuild
          });
        },
        onBack: () => Navigator.pop(context),
        onSuggestionsChanged: (w) => setState(() => _suggestionsWidget = w),
      ),

      body: !_locationReady
          ? Loader()
          : Stack(
              children: [
                Column(
                  children: [
                    SizedBox(
                      height: screenHeight * mapHeightRatio,
                      child: Stack(
                        children: [
                          AppGoogleMap(
                            currentPosition: _currentPos!,
                            onMapCreated: (c) => mapController = c,
                            onMarkerDragEnd: _onMarkerChange,
                            onCameraMove: (pos) {
                              _currentPos = pos;
                              // _searchCtrl.clear();
                              setState(() {});
                            },
                            onCameraIdle: (pos) {
                              // _searchCtrl.clear();
                              _onMarkerChange(_currentPos!);
                            },
                          ),

                          Positioned(
                            bottom: 16,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: GestureDetector(
                                onTap: () => _initLocation(moveCamera: true),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.green.withValues(alpha: 0.85),
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.12,
                                        ),
                                        blurRadius: 6,
                                        offset: Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.my_location,
                                        size: 18,
                                        color: Colors.white,
                                      ),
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
                      child: Form(
                        key: _formKey,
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

                              if (_regionMatched) ...[
                                const SizedBox(height: 15),
                                _loadingAddress
                                    ? _shimmerField()
                                    : _input(
                                        "House/Flat/Block No.",
                                        houseCtrl,
                                        houseFocus,
                                        postalFocus,
                                      ),
                                const SizedBox(height: 15),
                                _loadingAddress
                                    ? _shimmerField()
                                    : _input(
                                        "Postal code.",
                                        postalCodeCtrl,
                                        postalFocus,
                                        landmarkFocus,
                                        TextInputType.number,
                                      ),
                                const SizedBox(height: 15),
                                _loadingAddress
                                    ? _shimmerField()
                                    : _input(
                                        "Landmark.",
                                        landmarkCtrl,
                                        landmarkFocus,
                                        phoneFocus,
                                      ),
                                const SizedBox(height: 15),
                                _deliverToPersonBox(),
                                const SizedBox(height: 15),
                                _addressTypeSelector(),
                              ],
                            ],
                          ),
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
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
          border: Border(
            top: BorderSide(color: Colors.grey.shade300, width: 1),
          ),
        ),
        child: SizedBox(
          height: 52,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _canSubmit
                  ? AppColor.primaryColor
                  : Colors.grey.shade300,
              elevation: _canSubmit ? 2 : 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () async {
              FocusScope.of(context).unfocus();
              if (!_formKey.currentState!.validate()) {
                await Future.delayed(const Duration(milliseconds: 100));
                Scrollable.ensureVisible(
                  _formKey.currentContext!,
                  duration: Duration(milliseconds: 300),
                );
                return;
              }
              (widget.formAction == AddressFormAction.add)
                  ? addNewAddress()
                  : editAddress();
            },
            child: Text(
              (widget.formAction == AddressFormAction.add) ? "Save" : "Save",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: _canSubmit ? Colors.white : Colors.grey.shade600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _locationInfoBox() {
    final regionProvider = context.read<RegionProvider>();
    Color? getStatusColor() {
      if (_regionCheckData?.status == RegionCheckStatus.mismatch)
        return Colors.orange;
      if (_regionCheckData?.status == RegionCheckStatus.notFound)
        return Colors.red;
      return null;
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
            children: [
              Image.asset("assets/gps.png", width: 20, height: 28),
              SizedBox(width: 10),
              Expanded(
                child: _loadingAddress
                    ? Shimmer.fromColors(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 14,
                              width: double.infinity,
                              color: Colors.white,
                            ),
                            SizedBox(height: 6),
                            Container(
                              height: 14,
                              width: 180,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      )
                    : Text(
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
          if (_regionCheckData != null &&
              _regionCheckData?.status != RegionCheckStatus.ok) ...[
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: getStatusColor()?.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: getStatusColor()!, width: 1.2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _regionCheckData?.status == RegionCheckStatus.mismatch
                        ? 'Your home region is ${regionProvider.currentRegionName}, but your nearest delivery region is ${_regionCheckData?.region}.'
                        : _regionCheckData?.message ??
                              'Your location is not serviceable.',
                    style: TextStyle(
                      height: 1.35,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (_regionCheckData?.status ==
                      RegionCheckStatus.mismatch) ...[
                    const SizedBox(height: 6),
                    GestureDetector(
                      onTap: () => _switchRegion(_regionCheckData!.region!),
                      child: Text(
                        'Switch home region to ${_regionCheckData!.region}',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.orange,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _shimmerField() => Shimmer.fromColors(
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
            Row(
              children: [
                const Icon(Icons.person, color: Colors.blue, size: 22),
                SizedBox(width: 8),
                Text(
                  "Deliver to",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Spacer(),
                Icon(
                  _personExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: Colors.black54,
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (!_personExpanded) ...[
              Text(
                nameCtrl.text.isNotEmpty
                    ? nameCtrl.text
                    : "Tap to enter recipient name",
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
              SizedBox(height: 4),
              Text(
                phoneCtrl.text.isNotEmpty
                    ? "Phone: ${phoneCtrl.text}"
                    : "Tap to enter phone number",
                style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
              ),
            ],
            if (_personExpanded) ...[
              SizedBox(height: 12),
              TextFormField(
                controller: nameCtrl,
                decoration: InputDecoration(
                  labelText: "Full Name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return "Name is required";
                  return null;
                },
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: "Phone Number",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return "Phone is required";
                  if (!RegExp(r'^[6-9]\d{9}$').hasMatch(v))
                    return "Enter valid 10-digit phone";
                  return null;
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _addressTypeSelector() {
    return Row(
      children: [
        _typeChip(AddressTypes.home, Icons.home_filled),
        SizedBox(width: 8),
        _typeChip(AddressTypes.work, Icons.work),
        SizedBox(width: 8),
        _typeChip(AddressTypes.other, Icons.location_city),
      ],
    );
  }

  Widget _typeChip(AddressTypes type, IconData icon) {
    final bool isSelected = _addressType == type;
    return GestureDetector(
      onTap: () => setState(() => _addressType = type),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.green.withValues(alpha: 0.12)
              : Colors.grey.shade200,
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
            SizedBox(width: 6),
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
}
