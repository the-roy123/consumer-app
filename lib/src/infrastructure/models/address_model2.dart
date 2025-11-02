import 'dart:convert';

import 'package:flutter/material.dart';

// AddressModel addressModelFromJson(String str) =>
//     AddressModel.fromJson(json.decode(str));

// String? addressModelToJson(AddressModel data) => json.encode(data.toJson());

// class AddressModel2 {
//     AddressModel2({
//         this.address,
//     // this.isOfficeProvided=false,
//   });

//   List<Address?>? address;
//   // bool isOfficeProvided;

//   factory AddressModel2.fromJson(Map<String, dynamic> json) => AddressModel2(
//         address: json["Address"] == null
//             ? null
//             : List<Address>.from(
//                 json["Address"].map((x) => Address.fromJson(x))),
//       );

//   Map<String, dynamic> toJson() => {
//         "Address": address == null
//             ? null
//             : List<dynamic>.from(address!.map((x) => x!.toJson())),
//       };
// }

enum AddressTypes {
    home("Home", Icons.home),
    office("Office",  Icons.work),
    other("Other", Icons.location_on);

    final String label;
    final IconData icon;
    const AddressTypes(this.label, this.icon);
}

class RegionModel {
    final String id;
    final String name;
    final String? icon;

    RegionModel({
        required this.id,
        required this.name,
        this.icon
    });
}


class HubModel {
    final String id;
    final String code;

    HubModel({
        required this.id,
        required this.code
    });
}

class RiderModel {
    final String id;
    final String name;

    RiderModel({
        required this.id,
        required this.name
    });
}

class Address2 {
    String? id;
    String? cid;
    String? addr;
    String? latitude;
    String? longitude;
    String? distanceFromHub;
    String? deliverTo;
    String? deliverCno;
    AddressTypes? label;
    RegionModel? region;
    HubModel? hub;
    RiderModel? rider;

    Address2({
        this.id,
        this.cid,
        this.addr,
        this.latitude,
        this.longitude,
        this.deliverTo,
        this.deliverCno,
        this.label,
        this.region,
        this.hub,
        this.rider
    });

  //   factory Address2.fromJson(Map<String, dynamic> json) => Address2(
  //       id: json["id"],
  //       cid: json["cid"],
  //       addr: json["addr"],
  //       latitude: json['latitude'],
  //       longitude: json['longitude'],
  //       deliverTo: json['deliver_to'],
  //       deliverCno: json['deliver_cno'],
  //       deliverCno: json['deliver_cno'],

  //       rid: json["rid"] == null ? null : json["rid"],
  //       hid: json["hid"] == null ? null : json["hid"],
  //       bid: json["bid"] == null ? null : json["bid"],
  //       distance: json["distance"] == null ? null : json["distance"],
  //       landmark: json["landmark"] == null ? null : json["landmark"],
  //       latitude: json["latitude"] == null ? null : json["latitude"],
  //       longitude: json["longitude"] == null ? null : json["longitude"],
  //       address: json["address"] == null ? null : json["address"],
  //       subarea: json["subarea"] == null ? null : json["subarea"],
  //       area: json["area"] == null ? null : json["area"],
  //       region: json["region"] == null ? null : json["region"],
  //       asa: json["asa"] == null ? null : json["asa"],
  //       asar: json["asar"] == null ? null : json["asar"],
  //       addr: json["addr"] == null ? null : json["addr"],
  //       google: json["google"] == null ? null : json["google"],
  //       label: json["label"] == null ? null : json["label"],
  //       pincode: json["pincode"] == null ? null : json["pincode"],
  //       visible: json["visible"] == null ? null : json["visible"],
  //       deliverTo: json["deliver_to"] == null ? null : json["deliver_to"],
  //       deliverCno: json["deliver_cno"] == null ? null : json["deliver_cno"],
  //       subStatus: json["subStatus"] == null ? null : json["subStatus"],
  //       isServiceable:
  //           json['isserviceable'] != null ? json['isserviceable'] == '1' : true,
  //       // is_office_provided: json['is_office_provided'] != null
  //       //     ? json['is_office_provided'] == '1'
  //       //     : true,
  //       // price: json["price"] == null ? null : json["price"],
  //     );

  // Map<String, dynamic> toJson() => {
  //       "id": id == null ? null : id,
  //       "cid": cid == null ? null : cid,
  //       "rid": rid == null ? null : rid,
  //       "hid": hid == null ? null : hid,
  //       "bid": bid == null ? null : bid,
  //       "distance": distance == null ? null : distance,
  //       "landmark": landmark == null ? null : landmark,
  //       "latitude": latitude == null ? null : latitude,
  //       "longitude": longitude == null ? null : longitude,
  //       "address": address == null ? null : address,
  //       "subarea": subarea == null ? null : subarea,
  //       "area": area == null ? null : area,
  //       "region": region == null ? null : region,
  //       "asa": asa == null ? null : asa,
  //       "asar": asar == null ? null : asar,
  //       "addr": addr == null ? null : addr,
  //       "google": google == null ? null : google,
  //       "label": label == null ? null : label,
  //       "pincode": pincode == null ? null : pincode,
  //       "visible": visible == null ? null : visible,
  //       "deliver_to": deliverTo == null ? null : deliverTo,
  //       "deliver_cno": deliverCno == null ? null : deliverCno,
  //       "subStatus": subStatus == null ? null : subStatus,
  //       'isserviceable': isServiceable,
  //       // 'is_office_provided': is_office_provided,
  //       // 'price': price,
  //     };
}
