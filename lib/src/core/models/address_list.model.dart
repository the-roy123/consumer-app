class AddressList {
  final int responseCode;
  final String responseMsg;
  final List<Address> response;

  AddressList({
    required this.responseCode,
    required this.responseMsg,
    required this.response,
  });

  factory AddressList.fromJson(Map<String, dynamic> json) {
    return AddressList(
      responseCode: json['ResponseCode'],
      responseMsg: json['ResponseMsg'],
      response: (json['response'] as List)
          .map((e) => Address.fromJson(e))
          .toList(),
    );
  }
}

class Address {
  final String id;
  final String regionId;
  final String radiusDistanceFromHub;
  final String travelDistanceFromHub;
  final String addr;
  final String hub;
  final String label;
  final String latitude;
  final String longitude;
  final String deliverTo;
  final String deliverCno;

  Address({
    required this.id,
    required this.regionId,
    required this.radiusDistanceFromHub,
    required this.travelDistanceFromHub,
    required this.addr,
    required this.hub,
    required this.label,
    required this.latitude,
    required this.longitude,
    required this.deliverTo,
    required this.deliverCno,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'],
      regionId: json['region_id'],
      radiusDistanceFromHub: json['radius_distance_from_hub'],
      travelDistanceFromHub: json['travel_distance_from_hub'],
      addr: json['addr'],
      hub: json['hub'],
      label: json['label'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      deliverTo: json['deliver_to'],
      deliverCno: json['deliver_cno'],
    );
  }
}
