import 'dart:async';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_google_places_sdk/flutter_google_places_sdk.dart';
import 'package:dailymoo/src/core/app_color.dart';

final _places = FlutterGooglePlacesSdk(AppConstants.GOOGLE_API);

class AddressAppBar extends StatefulWidget implements PreferredSizeWidget {
  final Function(double lat, double lng, String address) onPlaceSelected;
  final VoidCallback? onBack;

  const AddressAppBar({
    super.key,
    required this.onPlaceSelected,
    this.onBack,
  });

  @override
  State<AddressAppBar> createState() => _AddressAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 50);
}

class _AddressAppBarState extends State<AddressAppBar> {
  final TextEditingController _searchCtrl = TextEditingController();
  List<AutocompletePrediction> suggestions = [];
  Timer? _debounce;

  void _onTextChanged(String query) {
    if (query.isEmpty) {
      setState(() => suggestions = []);
      return;
    }

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () async {
      final result = await _places.findAutocompletePredictions(
        query,
        countries: ["in"], // restrict to india optional
      );

      setState(() => suggestions = result.predictions);
    });
  }

  Future<void> _selectPlace(AutocompletePrediction p) async {
    setState(() => suggestions = []);

    final detail = await _places.fetchPlace(
      p.placeId,
      fields: [
        PlaceField.Location,
        PlaceField.Address,
      ],
    );

    final loc = detail.place!.latLng!;
    final address = p.fullText;

    widget.onPlaceSelected(loc.lat, loc.lng, address);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          automaticallyImplyLeading: false,
          titleSpacing: 0,
          title: Row(
            children: [
              IconButton(
                onPressed: widget.onBack ?? () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_ios, color: AppColor.darkText),
              ),
              Expanded(
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: _onTextChanged,
                  decoration: InputDecoration(
                    hintText: 'Search delivery location',
                    hintStyle: TextStyle(color: Colors.grey.shade500),
                    contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade200,
                    prefixIcon: const Icon(Icons.search, color: Color.fromARGB(137, 45, 44, 44)),
                  ),
                ),
              ),
            ],
          ),
        ),

        suggestions.isEmpty
            ? const SizedBox.shrink()
            : Container(
                color: Colors.white,
                constraints: const BoxConstraints(maxHeight: 250),
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: suggestions.length,
                  separatorBuilder: (_, __) =>
                      Divider(height: 1, color: Colors.grey.shade200),
                  itemBuilder: (_, i) {
                    final p = suggestions[i];
                    return ListTile(
                      title: Text(p.fullText),
                      leading: const Icon(Icons.location_on, color: Colors.red),
                      onTap: () => _selectPlace(p),
                    );
                  },
                ),
              ),
      ],
    );
  }
}
