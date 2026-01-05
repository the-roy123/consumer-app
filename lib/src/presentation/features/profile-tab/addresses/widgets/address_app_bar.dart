import 'dart:async';

import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_google_places_sdk/flutter_google_places_sdk.dart';

final _places = FlutterGooglePlacesSdk(AppConstants.GOOGLE_API);

class AddressAppBar extends StatefulWidget implements PreferredSizeWidget {
  final Function(double lat, double lng, String address) onPlaceSelected;
  final Function(Widget?) onSuggestionsChanged;
  final VoidCallback? onBack;
  final TextEditingController searchController;

  const AddressAppBar({
    super.key,
    required this.onPlaceSelected,
    required this.onSuggestionsChanged,
    this.onBack,
    required this.searchController,
  });

  @override
  State<AddressAppBar> createState() => _AddressAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 5);
}

class _AddressAppBarState extends State<AddressAppBar> {
  List<AutocompletePrediction> _suggestions = [];
  Timer? _debounce;

  void _onTextChanged(String query) {
    print('%%%%query=${query}');
    if (query.isEmpty) {
      _suggestions.clear();
      widget.onSuggestionsChanged(null);
      return;
    }

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () async {
      try {
        final result = await _places.findAutocompletePredictions(
          query,
          countries: ["in"],
        );
        if (!mounted) return;
        print('%%%%Hiii');

        _suggestions = result.predictions;
        print('%%%%_suggestions=${_suggestions}');

        widget.onSuggestionsChanged(_buildSuggestionDropdown());
      } catch (_) {}
    });
  }

  Future<void> _selectPlace(AutocompletePrediction p) async {
    widget.onSuggestionsChanged(null);

    final detail = await _places.fetchPlace(
      p.placeId,
      fields: [PlaceField.Location, PlaceField.Address],
    );

    final loc = detail.place!.latLng!;
    widget.onPlaceSelected(loc.lat, loc.lng, p.fullText);

    widget.searchController.text = p.fullText;
  }

  Widget _buildSuggestionDropdown() {
    return Container(
      color: Colors.white,
      constraints: const BoxConstraints(maxHeight: 300),
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: _suggestions.length,
        separatorBuilder: (_, __) =>
            Divider(height: 1, color: Colors.grey.shade300),
        itemBuilder: (_, i) {
          final p = _suggestions[i];
          print('%%%%After=${p.fullText}');
          return ListTile(
            leading: const Icon(Icons.location_on, color: Colors.red),
            title: Text(p.fullText),
            onTap: () => _selectPlace(p),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: const Color.fromARGB(255, 157, 157, 157), // divider color
            width: 1, // thickness
          ),
        ),
      ),
      child: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: 12), // ✅ space on right
          child: Row(
            children: [
              IconButton(
                onPressed: widget.onBack ?? () => Navigator.pop(context),
                icon: const Icon(
                  Icons.arrow_back_ios,
                  color: AppColor.darkText,
                ),
              ),
              Expanded(
                child: TextField(
                  controller: widget.searchController,
                  onChanged: _onTextChanged,
                  decoration: InputDecoration(
                    hintText: 'Search delivery location',
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade200,
                    prefixIcon: const Icon(Icons.search, color: Colors.black54),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
