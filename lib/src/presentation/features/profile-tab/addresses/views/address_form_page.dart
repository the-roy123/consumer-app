import 'dart:async';
import 'dart:io';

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
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart' as loc;
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class AddressFormPage extends StatefulWidget {
  final AddressFormAction formAction;
  final AddressModel? addressData;

  const AddressFormPage({
    super.key,
    required this.formAction,
    this.addressData,
  });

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
  final FocusNode deliverToFocus = FocusNode();
  final FocusNode phoneFocus = FocusNode();

  bool _locationReady = false;
  bool _loadingAddress = false;
  bool _regionMatched = false;
  bool _personExpanded = false;

  String _formattedAddress = '';
  LatLng? _currentPos;
  Timer? _markerDebounce;

  RegionCheckModel? _regionCheckData;
  AddressTypes _addressType = AddressTypes.home;

  GoogleMapController? mapController;
  Widget? _suggestionsWidget;

  bool get _canSubmit =>
      _currentPos != null &&
      houseCtrl.text.isNotEmpty &&
      postalCodeCtrl.text.isNotEmpty &&
      landmarkCtrl.text.isNotEmpty &&
      RegExp(r'^[6-9]\d{9}$').hasMatch(phoneCtrl.text.trim()) &&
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

    houseCtrl.dispose();
    postalCodeCtrl.dispose();
    landmarkCtrl.dispose();
    nameCtrl.dispose();
    phoneCtrl.dispose();
    _searchCtrl.dispose();

    _markerDebounce?.cancel();
    houseFocus.dispose();
    postalFocus.dispose();
    landmarkFocus.dispose();
    phoneFocus.dispose();
    deliverToFocus.dispose();
    super.dispose();
    super.dispose();
  }

  Future<void> _setDeliverTo() async {
    final pref = getIt<SharedPreferencesService>();
    nameCtrl.text = (await pref.getString(SpConstants.NAME)) ?? '';
    phoneCtrl.text = (await pref.getString(SpConstants.CONTACT_NUMBER)) ?? '';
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

  Widget _addressTypeSelector(void Function(void Function()) sheetSetState) {
    return Row(
      children: [
        _typeChip(AddressTypes.home, Icons.home_filled, sheetSetState),
        SizedBox(width: 8),
        _typeChip(AddressTypes.work, Icons.work, sheetSetState),
        SizedBox(width: 8),
        _typeChip(AddressTypes.other, Icons.location_city, sheetSetState),
      ],
    );
  }

  Widget _typeChip(
    AddressTypes type,
    IconData icon,
    void Function(void Function()) sheetSetState,
  ) {
    final bool isSelected = _addressType == type;
    return GestureDetector(
      onTap: () {
        sheetSetState(() {
          _addressType = type;
        });
      },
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

  Future<bool> _ensureLocationPermission() async {
    final location = loc.Location();

    bool serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) return false;
    }

    var permission = await location.hasPermission();
    if (permission == loc.PermissionStatus.denied) {
      permission = await location.requestPermission();
    }

    if (permission == loc.PermissionStatus.denied ||
        permission == loc.PermissionStatus.deniedForever) {
      return false;
    }

    return true;
  }

  double? initLat;
  double? initlng;

  Future<void> _initLocation({bool moveCamera = false}) async {
    if (initLat != null && initlng != null && _locationReady) {
      final pos = LatLng(initLat!, initlng!);

      if (moveCamera) _moveToNewLocation(pos);
      _onMarkerChange(pos);
      setState(() => _locationReady = true);
      return;
    }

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
      if (Platform.isIOS) {
        await Future.delayed(const Duration(milliseconds: 300));
      }

      final data = await location.getLocation();
      initLat = data.latitude!;
      initlng = data.longitude!;
      final pos = LatLng(data.latitude!, data.longitude!);

      if (moveCamera) _moveToNewLocation(pos);
      _onMarkerChange(pos);
      setState(() => _locationReady = true);
    }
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

    _markerDebounce = Timer(const Duration(milliseconds: 500), () async {
      final placemarks = await placemarkFromCoordinates(
        pos.latitude,
        pos.longitude,
      );
      final place = placemarks.first;

      postalCodeCtrl.text = place.postalCode ?? "";
      await _checkRegion(pos);

      setState(() {
        _formattedAddress =
            "${place.locality}, ${place.administrativeArea}, ${place.postalCode}";
        _loadingAddress = false;
      });
    });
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
            SizedBox(
              width: double.infinity,
              child: Container(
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
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: AppColor.primaryColor,
                            decoration: TextDecoration.underline,
                            decorationStyle: TextDecorationStyle.dotted,
                            decorationColor: AppColor.primaryColor,
                            decorationThickness: 2, // optional, looks nicer
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _switchRegion(String regionName) async {
    final regionProvider = context.read<RegionProvider>();
    regionProvider.setRegionName(regionName);
    await _onMarkerChange(_currentPos!);
    setState(() => _regionMatched = true);
  }

  Future<void> _checkRegion(LatLng pos) async {
    final pref = getIt<SharedPreferencesService>();
    final region = await pref.getString(SpConstants.ADDRESS);
    final http = HttpService();

    final result = await http.checkRegionFromLatLng(
      pos.latitude,
      pos.longitude,
      region ?? '',
    );

    setState(() {
      _regionCheckData = result;
      _regionMatched = result.status == RegionCheckStatus.ok;
    });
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
      Navigator.of(context).pop();

      // 2️⃣ Close AddressFormPage and notify previous screen
      Navigator.of(context).pop(true);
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
      Navigator.of(context).pop();

      // 2️⃣ Close AddressFormPage and notify previous screen
      Navigator.of(context).pop(true);
    } catch (e) {
      String msg = 'Something went wrong.';
      _toastService.showToast(message: msg, duration: 5);

      _toastService.closeAllLoading();
    }
  }

  Widget _input(
    String hint,
    TextEditingController ctrl,
    FocusNode focusNode,
    FocusNode? nextFocus, [
    TextInputType t = TextInputType.text,
    ValueChanged<String>? onChanged,
    int? maxLength,
    List<TextInputFormatter>? formatters,
  ]) {
    return TextFormField(
      controller: ctrl,
      focusNode: focusNode,
      keyboardType: t,
      textInputAction: nextFocus == null
          ? TextInputAction.done
          : TextInputAction.next,
      maxLength: maxLength,
      buildCounter: maxLength == null
          ? null
          : (_, {required currentLength, maxLength, required isFocused}) =>
                null,

      inputFormatters:
          formatters ??
          (maxLength != null
              ? [LengthLimitingTextInputFormatter(maxLength)]
              : null),
      validator: (value) {
        if (value == null || value.trim().isEmpty) return "$hint is required";

        if (hint == 'Phone number' &&
            !RegExp(r'^[6-9]\d{9}$').hasMatch(value.trim())) {
          return "Enter a valid 10-digit  mobile number";
        }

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
      onChanged: onChanged,
      onFieldSubmitted: (_) {
        if (nextFocus != null) {
          FocusScope.of(context).requestFocus(nextFocus);
        } else {
          FocusScope.of(context).unfocus();
        }
      },
    );
  }

  /// 🔥 ACTION SHEET
  void _openAddressActionSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, sheetSetState) {
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.65,
                  child: Column(
                    children: [
                      // 🔹 Drag Handle
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        width: 40,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade400,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),

                      // 🔹 Heading Row
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                "Delivery address details",
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // 🔹 Form Content
                      Expanded(
                        child: Form(
                          key: _formKey,
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                if (_regionMatched) ...[
                                  const SizedBox(height: 10),
                                  _input(
                                    "House / Flat No",
                                    houseCtrl,
                                    houseFocus,
                                    postalFocus,
                                    TextInputType.text,
                                    (_) => sheetSetState(() {}),
                                  ),
                                  const SizedBox(height: 15),
                                  _input(
                                    "Postal Code",
                                    postalCodeCtrl,
                                    postalFocus,
                                    landmarkFocus,
                                    TextInputType.number,
                                    (_) => sheetSetState(() {}),
                                  ),
                                  const SizedBox(height: 15),
                                  _input(
                                    "Landmark",
                                    landmarkCtrl,
                                    landmarkFocus,
                                    deliverToFocus,
                                    TextInputType.text,
                                    (_) => sheetSetState(() {}),
                                  ),
                                  const SizedBox(height: 15),
                                  _input(
                                    "Deliver To",
                                    nameCtrl,
                                    deliverToFocus,
                                    phoneFocus,
                                    TextInputType.text,
                                    (_) => sheetSetState(() {}),
                                  ),
                                  const SizedBox(height: 15),
                                  _input(
                                    "Phone number",
                                    phoneCtrl,
                                    phoneFocus,
                                    null,
                                    TextInputType.number,
                                    (_) => sheetSetState(() {}),
                                    10,
                                  ),
                                  const SizedBox(height: 15),
                                  _addressTypeSelector(sheetSetState),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),

                      // 🔹 Save Button
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _canSubmit
                                  ? AppColor.primaryColor
                                  : Colors.grey.shade300,
                            ),
                            onPressed: _canSubmit
                                ? () {
                                    FocusScope.of(context).unfocus();
                                    if (!_formKey.currentState!.validate())
                                      return;

                                    widget.formAction == AddressFormAction.add
                                        ? addNewAddress()
                                        : editAddress();
                                  }
                                : null,
                            child: Text(
                              "Save Address",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: _canSubmit
                                    ? Colors.white
                                    : Colors.black54,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AddressAppBar(
        searchController: _searchCtrl,
        onPlaceSelected: (lat, lng, desc) async {
          final newPos = LatLng(lat, lng);
          await _onMarkerChange(newPos);
          await mapController?.animateCamera(
            CameraUpdate.newLatLngZoom(newPos, 18),
          );
          _suggestionsWidget = null;
          setState(() {
            _currentPos = newPos;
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
                    Expanded(
                      // height: MediaQuery.of(context).size.height * 0.7,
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
                                onTap: () async {
                                  final allowed =
                                      await _ensureLocationPermission();
                                  if (!allowed) return;
                                  if (allowed) {
                                    if (Platform.isIOS) {
                                      await Future.delayed(
                                        const Duration(milliseconds: 300),
                                      );
                                    }
                                    await _initLocation(moveCamera: true);
                                  }
                                },
                                // _initLocation(moveCamera: true),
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
                    Divider(height: 1, color: Colors.black12),

                    SizedBox(height: 20),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Your location",
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      child: _locationInfoBox(),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: SizedBox(
                        width: double.infinity,

                        height: 48,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _regionMatched
                                ? AppColor.primaryColor
                                : Colors.grey.shade300,
                          ),
                          onPressed: _regionMatched
                              ? _openAddressActionSheet
                              : null,
                          child: const Text(
                            "Add more details",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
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
    );
  }

  // ---- Your existing helpers (_input, _locationInfoBox, etc.) remain SAME ----
}
