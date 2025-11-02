import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AppGoogleMap extends StatelessWidget {
  final LatLng currentPosition;
  final Function(GoogleMapController) onMapCreated;
  final Function(LatLng) onMarkerDragEnd;

  const AppGoogleMap({
    super.key,
    required this.currentPosition,
    required this.onMapCreated,
    required this.onMarkerDragEnd,
  });

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: currentPosition,
        zoom: 16,
      ),
      myLocationEnabled: true,
      myLocationButtonEnabled: false, // we use custom button
      markers: {
        Marker(
          markerId: const MarkerId("marker"),
          position: currentPosition,
          draggable: true,
          onDragEnd: onMarkerDragEnd,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        )
      },
      onMapCreated: onMapCreated,
    );
  }
}
