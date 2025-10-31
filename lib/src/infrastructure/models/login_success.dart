import 'dart:convert';

LoginSuccess loginSuccessFromJson(String str) =>
    LoginSuccess.fromJson(json.decode(str));

String loginSuccessToJson(LoginSuccess data) => json.encode(data.toJson());

class LoginSuccess {
  LoginSuccess({
    this.id,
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
    this.loginSuccessClass,
    this.address,
    this.dob,
    this.fcmtoken,
    this.optin,
    this.vacationfrom,
    this.vacationto,
    this.refby,
    this.accessToken,
    this.customer_type,
  });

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
  dynamic hub;
  dynamic rider;
  String? source;
  String? refcode;
  dynamic credit;
  String? ltdatetime;
  String? ltamount;
  String? balance;
  String? platform;
  String? appver;
  String? latitude;
  String? longitude;
  String? doj;
  String? toj;
  String? status;
  dynamic dnd;
  dynamic block;
  dynamic loginSuccessClass;
  dynamic address;
  String? dob;
  String? fcmtoken;
  String? optin;
  String? vacationfrom;
  String? vacationto;
  String? refby;
  String? accessToken;
  String? customer_type;

  factory LoginSuccess.fromJson(Map<String, dynamic> json) => LoginSuccess(
      id: json["id"],
      adid: json["adid"],
      rid: json["rid"],
      hid: json["hid"],
      cno: json["cno"],
      title: json["title"],
      name: json["name"],
      email: json["email"],
      region: json["region"],
      area: json["area"],
      subarea: json["subarea"],
      hub: json["hub"],
      rider: json["rider"],
      source: json["source"],
      refcode: json["refcode"],
      credit: json["credit"],
      ltdatetime: json["ltdatetime"],
      ltamount: json["ltamount"],
      balance: json["balance"],
      platform: json["platform"],
      appver: json["appver"],
      latitude: json["latitude"],
      longitude: json["longitude"],
      doj: json["doj"],
      toj: json["toj"],
      status: json["status"],
      dnd: json["dnd"],
      block: json["block"],
      loginSuccessClass: json["class"],
      address: json["address"],
      dob: json["dob"],
      fcmtoken: json["fcmtoken"],
      optin: json["optin"],
      vacationfrom: json["vacationfrom"],
      vacationto: json["vacationto"],
      refby: json["refby"],
      accessToken: json["access_token"],
      customer_type: json["customer_type"]);

  Map<String, dynamic> toJson() => {
        "id": id,
        "adid": adid,
        "rid": rid,
        "hid": hid,
        "cno": cno,
        "title": title,
        "name": name,
        "email": email,
        "region": region,
        "area": area,
        "subarea": subarea,
        "hub": hub,
        "rider": rider,
        "source": source,
        "refcode": refcode,
        "credit": credit,
        "ltdatetime": ltdatetime,
        "ltamount": ltamount,
        "balance": balance,
        "platform": platform,
        "appver": appver,
        "latitude": latitude,
        "longitude": longitude,
        "doj": doj,
        "toj": toj,
        "status": status,
        "dnd": dnd,
        "block": block,
        "class": loginSuccessClass,
        "address": address,
        "dob": dob,
        "fcmtoken": fcmtoken,
        "optin": optin,
        "vacationfrom": vacationfrom,
        "vacationto": vacationto,
        "refby": refby,
        "access_token": accessToken,
        "customer_type": customer_type
      };
}
