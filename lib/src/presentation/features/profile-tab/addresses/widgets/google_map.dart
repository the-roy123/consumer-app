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
        markerIcon = await BitmapDescriptor.asset(
        const ImageConfiguration(size: Size(32, 48)), // icon size
          'assets/gps.png',
        );
        setState(() {});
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
      initialCameraPosition: CameraPosition(
        target: widget.currentPosition,
        zoom: 16,
      ),
      myLocationEnabled: true,
      myLocationButtonEnabled: false,
      onMapCreated: widget.onMapCreated,
      onCameraMove: (pos) { widget!.onMarkerDragEnd(pos.target);},
      onCameraIdle: () {widget!.onMarkerDragEnd(widget.currentPosition);},
      markers: {
        Marker(
          markerId: const MarkerId("pin"),
          position: widget.currentPosition,
          draggable: true,
          onDragEnd: widget?.onMarkerDragEnd,
          icon: markerIcon ?? BitmapDescriptor.defaultMarker
        )
      },
    );
  }
}
