import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AppGoogleMap extends StatefulWidget {
  final LatLng currentPosition;
  final Function(GoogleMapController) onMapCreated;
  final Function(LatLng) onMarkerDragEnd;
  final Function(LatLng) onCameraMove;
  final Function(LatLng) onCameraIdle;

  const AppGoogleMap({
    super.key,
    required this.currentPosition,
    required this.onMapCreated,
    required this.onMarkerDragEnd,
    required this.onCameraMove,
    required this.onCameraIdle,
  });

  @override
  State<AppGoogleMap> createState() => _AppGoogleMapState();
}

class _AppGoogleMapState extends State<AppGoogleMap>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  BitmapDescriptor? markerIcon;

  Future<void> _loadMarkerIcon() async {
    final icon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(26, 38)), // Adjust marker size
      'assets/gps.png',
    );
    setState(() {
      markerIcon = icon;
    });
  }

  @override
  void initState() {
    super.initState();
    _loadMarkerIcon();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return GoogleMap(
      mapType: MapType.normal,
      initialCameraPosition: CameraPosition(
        target: widget.currentPosition,
        zoom: 16,
      ),
      myLocationEnabled: true,
      myLocationButtonEnabled: false,
      zoomControlsEnabled: false,
      onMapCreated: widget.onMapCreated,

      /// 👇 Correct callbacks
      onCameraMove: (position) => widget.onCameraMove(position.target),
      onCameraIdle: () => widget.onCameraIdle(widget.currentPosition),

      /// 👇 Marker correctly tied to currentPosition
      markers: {
        Marker(
          markerId: const MarkerId("selected_marker"),
          position: widget.currentPosition,
          draggable: true,
          onDragEnd: widget.onMarkerDragEnd,
          icon:
              markerIcon ??
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        ),
      },
    );
  }
}
