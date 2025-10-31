import 'dart:convert';

AddressModel addressModelFromJson(String str) =>
    AddressModel.fromJson(json.decode(str));

String? addressModelToJson(AddressModel data) => json.encode(data.toJson());

class AddressModel {
  AddressModel({
    this.address,
    // this.isOfficeProvided=false,
  });

  List<Address?>? address;
  // bool isOfficeProvided;

  factory AddressModel.fromJson(Map<String, dynamic> json) => AddressModel(
        address: json["Address"] == null
            ? null
            : List<Address>.from(
                json["Address"].map((x) => Address.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "Address": address == null
            ? null
            : List<dynamic>.from(address!.map((x) => x!.toJson())),
      };
}

class Address {
  Address({
    this.id,
    this.cid,
    this.rid,
    this.hid,
    this.bid,
    this.distance,
    this.landmark,
    this.latitude,
    this.longitude,
    this.address,
    this.subarea,
    this.area,
    this.region,
    this.asa,
    this.asar,
    this.addr,
    this.google,
    this.label,
    this.pincode,
    this.visible,
    this.deliverTo,
    this.deliverCno,
    this.subStatus,
    this.notAvailable,
    this.isServiceable = true,
    // this.is_office_provided = false,
    // this.price = 0,
  });

  String? id;
  String? cid;
  String? rid;
  String? hid;
  String? bid;
  String? distance;
  String? landmark;
  String? latitude;
  String? longitude;
  String? address;
  String? subarea;
  String? area;
  String? region;
  String? asa;
  String? asar;
  String? addr;
  String? google;
  String? label;
  String? pincode;
  String? visible;
  String? deliverTo;
  String? deliverCno;
  bool? subStatus;
  bool? notAvailable;
  bool isServiceable;
  // bool is_office_provided;
  // int price;

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        id: json["id"] == null ? null : json["id"],
        cid: json["cid"] == null ? null : json["cid"],
        rid: json["rid"] == null ? null : json["rid"],
        hid: json["hid"] == null ? null : json["hid"],
        bid: json["bid"] == null ? null : json["bid"],
        distance: json["distance"] == null ? null : json["distance"],
        landmark: json["landmark"] == null ? null : json["landmark"],
        latitude: json["latitude"] == null ? null : json["latitude"],
        longitude: json["longitude"] == null ? null : json["longitude"],
        address: json["address"] == null ? null : json["address"],
        subarea: json["subarea"] == null ? null : json["subarea"],
        area: json["area"] == null ? null : json["area"],
        region: json["region"] == null ? null : json["region"],
        asa: json["asa"] == null ? null : json["asa"],
        asar: json["asar"] == null ? null : json["asar"],
        addr: json["addr"] == null ? null : json["addr"],
        google: json["google"] == null ? null : json["google"],
        label: json["label"] == null ? null : json["label"],
        pincode: json["pincode"] == null ? null : json["pincode"],
        visible: json["visible"] == null ? null : json["visible"],
        deliverTo: json["deliver_to"] == null ? null : json["deliver_to"],
        deliverCno: json["deliver_cno"] == null ? null : json["deliver_cno"],
        subStatus: json["subStatus"] == null ? null : json["subStatus"],
        isServiceable:
            json['isserviceable'] != null ? json['isserviceable'] == '1' : true,
        // is_office_provided: json['is_office_provided'] != null
        //     ? json['is_office_provided'] == '1'
        //     : true,
        // price: json["price"] == null ? null : json["price"],
      );

  Map<String, dynamic> toJson() => {
        "id": id == null ? null : id,
        "cid": cid == null ? null : cid,
        "rid": rid == null ? null : rid,
        "hid": hid == null ? null : hid,
        "bid": bid == null ? null : bid,
        "distance": distance == null ? null : distance,
        "landmark": landmark == null ? null : landmark,
        "latitude": latitude == null ? null : latitude,
        "longitude": longitude == null ? null : longitude,
        "address": address == null ? null : address,
        "subarea": subarea == null ? null : subarea,
        "area": area == null ? null : area,
        "region": region == null ? null : region,
        "asa": asa == null ? null : asa,
        "asar": asar == null ? null : asar,
        "addr": addr == null ? null : addr,
        "google": google == null ? null : google,
        "label": label == null ? null : label,
        "pincode": pincode == null ? null : pincode,
        "visible": visible == null ? null : visible,
        "deliver_to": deliverTo == null ? null : deliverTo,
        "deliver_cno": deliverCno == null ? null : deliverCno,
        "subStatus": subStatus == null ? null : subStatus,
        'isserviceable': isServiceable,
        // 'is_office_provided': is_office_provided,
        // 'price': price,
      };
}
