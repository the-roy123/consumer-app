import 'dart:core';

import 'package:dailymoo/src/core/models/region.model.dart';

class AddressModel {
  String? id;
  final String houseNo;
  final String latitude;
  final String longitude;
  final String landmark;
  final String deliverTo;
  final String deliverCno;
  final String label;
  final String pincode;
  String? addr;
  String? riderId;
  String? riderName;
  String? hub;
  String? distanceByRadiousFromHub;
  String? distanceByTravleFromHub;
  final String region;
  bool isEditable;
  bool isDeletable;

  AddressModel({
    this.id,
    required this.houseNo,
    required this.latitude,
    required this.longitude,
    required this.landmark,
    required this.deliverTo,
    required this.deliverCno,
    required this.label,
    required this.pincode,
    this.addr,
    this.riderId,
    this.riderName,
    this.hub,
    this.distanceByRadiousFromHub,
    this.distanceByTravleFromHub,
    required this.region,
    this.isEditable = true,
    this.isDeletable = true,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id'],
      houseNo: (json['house_no'] ?? '').toString(),
      latitude: (json['latitude'] ?? '').toString(),
      longitude: (json['longitude'] ?? '').toString(),
      landmark: (json['landmark'] ?? ''),
      deliverTo: (json['deliver_to'] ?? '').toString(),
      deliverCno: (json['deliver_cno'] ?? '').toString(),
      label: (json['label'] ?? '').toString(),
      region: json["region"],
      pincode: json['pincode'],
      addr: json['addr'],
      riderId: json['rid'].toString(),
      riderName: json['rider_name'].toString(),
      hub: json['hub_code'].toString(),
      distanceByRadiousFromHub: json['radius_distance_from_hub'].toString(),
      distanceByTravleFromHub: json['travel_distance_from_hub'].toString(),
      isEditable: json['isEditable'],
      isDeletable: json['isDeletable'],
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{
      "house_no": houseNo,
      "latitude": latitude,
      "longitude": longitude,
      "landmark": landmark,
      "deliver_to": deliverTo,
      "deliver_cno": deliverCno,
      "label": label,
      "pincode": pincode,
      "region": region,
    };
    if (id != null) data["id"] = id;

    return data;
  }
}
