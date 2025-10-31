import 'dart:convert';

CustomerProfile customerProfileFromJson(String str) =>
    CustomerProfile.fromJson(json.decode(str));

String? customerProfileToJson(CustomerProfile data) =>
    json.encode(data.toJson());

class CustomerProfile {
  CustomerProfile({
    this.profile,
  });

  Profile? profile;

  factory CustomerProfile.fromJson(Map<String, dynamic> json) =>
      CustomerProfile(
        profile:
            json["profile"] == null ? null : Profile.fromJson(json["profile"]),
      );

  Map<String, dynamic> toJson() => {
        "profile": profile == null ? null : profile!.toJson(),
      };
}

class Profile {
  Profile(
      {this.id,
      this.adid,
      this.rid,
      this.hid,
      this.cno,
      this.title,
      this.name,
      this.email,
      this.region,
      this.area,
      this.subarea,
      this.hub,
      this.rider,
      this.source,
      this.refcode,
      this.credit,
      this.ltdatetime,
      this.ltamount,
      this.balance,
      this.platform,
      this.appver,
      this.latitude,
      this.longitude,
      this.doj,
      this.toj,
      this.status,
      this.dnd,
      this.block,
      this.profileClass,
      this.address,
      this.dob,
      this.fcmtoken,
      this.optin,
      this.vacationfrom,
      this.vacationto,
      this.refby,
      this.reftext,
      this.reflinktitle,
      this.reflinkicon,
      this.reflinkdesc,
      this.redirecturl,
      this.reficon,
      this.refsend,
      this.refterms,
      this.social,
      this.family,
      this.communication,
      this.setting,
      this.recent,
      this.device,
      this.activity,
      this.wallet,
      this.viewVacation,
      this.traceProduct});

  String? id;
  String? adid;
  String? rid;
  String? hid;
  String? cno;
  String? title;
  String? name;
  String? email;
  String? region;
  String? area;
  String? subarea;
  String? hub;
  String? rider;
  String? source;
  String? refcode;
  String? credit;
  DateTime? ltdatetime;
  String? ltamount;
  String? balance;
  Platform? platform;
  String? appver;
  String? latitude;
  String? longitude;
  String? doj;
  String? toj;
  String? status;
  String? dnd;
  String? block;
  String? profileClass;
  List<CustomerAddressModel?>? address;
  String? dob;
  String? fcmtoken;
  String? optin;
  dynamic vacationfrom;
  dynamic vacationto;
  String? refby;
  String? reftext;
  String? reflinktitle;
  String? reflinkicon;
  String? reflinkdesc;
  String? redirecturl;
  String? reficon;
  String? refsend;
  String? refterms;
  String? social;
  String? family;
  String? communication;
  String? setting;
  String? recent;
  bool? traceProduct;
  int? viewVacation;
  List<Device?>? device;
  List<Activity?>? activity;
  List<Activity?>? wallet;

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
        id: json["id"] == null ? null : json["id"],
        adid: json["adid"] == null ? null : json["adid"],
        rid: json["rid"] == null ? null : json["rid"],
        hid: json["hid"] == null ? null : json["hid"],
        cno: json["cno"] == null ? null : json["cno"],
        title: json["title"] == null ? null : json["title"],
        name: json["name"] == null ? null : json["name"],
        email: json["email"] == null ? null : json["email"],
        region: json["region"] == null ? null : json["region"],
        area: json["area"] == null ? null : json["area"],
        subarea: json["subarea"] == null ? null : json["subarea"],
        hub: json["hub"] == null ? null : json["hub"],
        rider: json["rider"] == null ? null : json["rider"],
        source: json["source"] == null ? null : json["source"],
        refcode: json["refcode"] == null ? null : json["refcode"],
        credit: json["credit"] == null ? null : json["credit"],
        ltdatetime: json["ltdatetime"] == null
            ? null
            : DateTime.parse(json["ltdatetime"]),
        ltamount: json["ltamount"] == null ? null : json["ltamount"],
        balance: json["balance"] == null ? null : json["balance"],
        platform: json["platform"] == null
            ? null
            : platformValues.map?[json["platform"]],
        appver: json["appver"] == null ? null : json["appver"],
        latitude: json["latitude"] == null ? null : json["latitude"],
        longitude: json["longitude"] == null ? null : json["longitude"],
        doj: json["doj"] == null ? null : json["doj"],
        toj: json["toj"] == null ? null : json["toj"],
        status: json["status"] == null ? null : json["status"],
        dnd: json["dnd"] == null ? null : json["dnd"],
        block: json["block"] == null ? null : json["block"],
        profileClass: json["class"] == null ? null : json["class"],
        address: json["address"] == null
            ? null
            : List<CustomerAddressModel>.from(
                json["address"].map((x) => CustomerAddressModel.fromJson(x))),
        dob: json["dob"] == null ? null : json["dob"],
        fcmtoken: json["fcmtoken"] == null ? null : json["fcmtoken"],
        optin: json["optin"] == null ? null : json["optin"],
        vacationfrom:
            json["vacationfrom"] == null ? null : json["vacationfrom"],
        vacationto: json["vacationto"] == null ? null : json["vacationto"],
        refby: json["refby"] == null ? null : json["refby"],
        reftext: json["reftext"] == null ? null : json["reftext"],
        reflinktitle:
            json["reflinktitle"] == null ? null : json["reflinktitle"],
        reflinkicon: json["reflinkicon"] == null ? null : json["reflinkicon"],
        reflinkdesc: json["reflinkdesc"] == null ? null : json["reflinkdesc"],
        redirecturl: json["redirecturl"] == null ? null : json["redirecturl"],
        reficon: json["reficon"] == null ? null : json["reficon"],
        refsend: json["refsend"] == null ? null : json["refsend"],
        refterms: json["refterms"] == null ? null : json["refterms"],
        social: json["social"] == null ? null : json["social"],
        family: json["family"] == null ? null : json["family"],
        communication:
            json["communication"] == null ? null : json["communication"],
        setting: json["setting"] == null ? null : json["setting"],
        recent: json["recent"] == null ? null : json["recent"],
        device: json["device"] == null
            ? null
            : List<Device>.from(json["device"].map((x) => Device.fromJson(x))),
        activity: json["activity"] == null
            ? null
            : List<Activity>.from(
                json["activity"].map((x) => Activity.fromJson(x))),
        wallet: json["wallet"] == null
            ? null
            : List<Activity>.from(
                json["wallet"].map((x) => Activity.fromJson(x))),
        viewVacation: json["viewvac"],
        traceProduct:
            json["traceProduct"] == null ? false : json["traceProduct"],
      );

  Map<String, dynamic> toJson() => {
        "id": id == null ? null : id,
        "adid": adid == null ? null : adid,
        "rid": rid == null ? null : rid,
        "hid": hid == null ? null : hid,
        "cno": cno == null ? null : cno,
        "title": title == null ? null : title,
        "name": name == null ? null : name,
        "email": email == null ? null : email,
        "region": region == null ? null : region,
        "area": area == null ? null : area,
        "subarea": subarea == null ? null : subarea,
        "hub": hub == null ? null : hub,
        "rider": rider == null ? null : rider,
        "source": source == null ? null : source,
        "refcode": refcode == null ? null : refcode,
        "credit": credit == null ? null : credit,
        "ltdatetime": ltdatetime == null ? null : ltdatetime!.toIso8601String(),
        "ltamount": ltamount == null ? null : ltamount,
        "balance": balance == null ? null : balance,
        "platform": platform == null ? null : platformValues.reverse?[platform],
        "appver": appver == null ? null : appver,
        "latitude": latitude == null ? null : latitude,
        "longitude": longitude == null ? null : longitude,
        "doj": doj == null ? null : doj,
        "toj": toj == null ? null : toj,
        "status": status == null ? null : status,
        "dnd": dnd == null ? null : dnd,
        "block": block == null ? null : block,
        "class": profileClass == null ? null : profileClass,
        "address": address == null
            ? null
            : List<dynamic>.from(address!.map((x) => x!.toJson())),
        "dob": dob == null ? null : dob,
        "fcmtoken": fcmtoken == null ? null : fcmtoken,
        "optin": optin == null ? null : optin,
        "vacationfrom": vacationfrom == null ? null : vacationfrom,
        "vacationto": vacationto == null ? null : vacationto,
        "refby": refby == null ? null : refby,
        "reftext": reftext == null ? null : reftext,
        "reflinktitle": reflinktitle == null ? null : reflinktitle,
        "reflinkicon": reflinkicon == null ? null : reflinkicon,
        "reflinkdesc": reflinkdesc == null ? null : reflinkdesc,
        "redirecturl": redirecturl == null ? null : redirecturl,
        "reficon": reficon == null ? null : reficon,
        "refsend": refsend == null ? null : refsend,
        "refterms": refterms == null ? null : refterms,
        "social": social == null ? null : social,
        "family": family == null ? null : family,
        "communication": communication == null ? null : communication,
        "setting": setting == null ? null : setting,
        "recent": recent == null ? null : recent,
        "device": device == null
            ? null
            : List<dynamic>.from(device!.map((x) => x!.toJson())),
        "activity": activity == null
            ? null
            : List<dynamic>.from(activity!.map((x) => x!.toJson())),
        "wallet": wallet == null
            ? null
            : List<dynamic>.from(wallet!.map((x) => x!.toJson())),
        "traceProdcut": traceProduct == null ? null : traceProduct
      };
}

class Activity {
  Activity({
    this.staff,
    this.event,
    this.action,
    this.description,
    this.datetime,
  });

  String? staff;
  String? event;
  String? action;
  String? description;
  DateTime? datetime;

  factory Activity.fromJson(Map<String, dynamic> json) => Activity(
        staff: json["staff"] == null ? null : json["staff"],
        event: json["event"] == null ? null : json["event"],
        action: json["action"] == null ? null : json["action"],
        description: json["description"] == null ? null : json["description"],
        datetime:
            json["datetime"] == null ? null : DateTime.parse(json["datetime"]),
      );

  Map<String, dynamic> toJson() => {
        "staff": staff == null ? null : staff,
        "event": event == null ? null : event,
        "action": action == null ? null : action,
        "description": description == null ? null : description,
        "datetime": datetime == null ? null : datetime!.toIso8601String(),
      };
}

class CustomerAddressModel {
  CustomerAddressModel({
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
  });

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

  factory CustomerAddressModel.fromJson(Map<String, dynamic> json) =>
      CustomerAddressModel(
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
      );

  Map<String, dynamic> toJson() => {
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
      };
}

class Device {
  Device({
    this.appver,
    this.model,
    this.platform,
    this.osrelease,
    this.bitrate,
    this.brand,
    this.manufacture,
    this.uuid,
    this.cno,
    this.datetime,
  });

  String? appver;
  String? model;
  Platform? platform;
  String? osrelease;
  String? bitrate;
  String? brand;
  String? manufacture;
  String? uuid;
  String? cno;
  DateTime? datetime;

  factory Device.fromJson(Map<String, dynamic> json) => Device(
        appver: json["appver"] == null ? null : json["appver"],
        model: json["model"] == null ? null : json["model"],
        platform: json["platform"] == null
            ? null
            : platformValues.map?[json["platform"]],
        osrelease: json["osrelease"] == null ? null : json["osrelease"],
        bitrate: json["bitrate"] == null ? null : json["bitrate"],
        brand: json["brand"] == null ? null : json["brand"],
        manufacture: json["manufacture"] == null ? null : json["manufacture"],
        uuid: json["uuid"] == null ? null : json["uuid"],
        cno: json["cno"] == null ? null : json["cno"],
        datetime:
            json["datetime"] == null ? null : DateTime.parse(json["datetime"]),
      );

  Map<String, dynamic> toJson() => {
        "appver": appver == null ? null : appver,
        "model": model == null ? null : model,
        "platform": platform == null ? null : platformValues.reverse?[platform],
        "osrelease": osrelease == null ? null : osrelease,
        "bitrate": bitrate == null ? null : bitrate,
        "brand": brand == null ? null : brand,
        "manufacture": manufacture == null ? null : manufacture,
        "uuid": uuid == null ? null : uuid,
        "cno": cno == null ? null : cno,
        "datetime": datetime == null ? null : datetime!.toIso8601String(),
      };
}

enum Platform { ANDROID, IOS }

final platformValues =
    EnumValues({"android": Platform.ANDROID, "ios": Platform.IOS});

class EnumValues<T> {
  Map<String?, T>? map;
  Map<T, String?>? reverseMap;

  EnumValues(this.map);

  Map<T, String?>? get reverse {
    if (reverseMap == null) {
      reverseMap = map!.map((k, v) => new MapEntry(v, k));
    }
    return reverseMap;
  }
}
