import 'dart:convert';

CurrentSubscriptionModel currentSubscriptionModelFromJson(String str) =>
    CurrentSubscriptionModel.fromJson(json.decode(str));

String? currentSubscriptionModelToJson(CurrentSubscriptionModel data) =>
    json.encode(data.toJson());

class CurrentSubscriptionModel {
  CurrentSubscriptionModel({
    this.subscription,
  });

  List<Subscription?>? subscription;

  factory CurrentSubscriptionModel.fromJson(Map<String, dynamic> json) =>
      CurrentSubscriptionModel(
        subscription: json["subscription"] == null
            ? null
            : List<Subscription>.from(
                json["subscription"].map((x) => Subscription.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "subscription": subscription == null
            ? null
            : List<dynamic>.from(subscription!.map((x) => x!.toJson())),
      };
}

class Subscription {
  Subscription({
    this.id,
    this.startdate,
    this.stopdate,
    this.created,
    this.updated,
    this.adid,
    this.start,
    this.qty,
    this.status,
    this.date,
    this.product,
    this.address,
  });

  String? id;
  DateTime? startdate;
  String? stopdate;
  DateTime? created;
  String? updated;
  String? adid;
  DateTime? start;
  String? qty;
  String? status;
  Date? date;
  List<SubscriptionProduct>? product;
  List<Map<String?, String?>?>? address;

  factory Subscription.fromJson(Map<String, dynamic> json) => Subscription(
        id: json["id"] == null ? null : json["id"],
        startdate: json["startdate"] == null
            ? null
            : DateTime.parse(json["startdate"]),
        stopdate: json["stopdate"] == null ? null : json["stopdate"],
        created:
            json["created"] == null ? null : DateTime.parse(json["created"]),
        updated: json["updated"] == null ? null : json["updated"],
        adid: json["adid"] == null ? null : json["adid"],
        start: json["start"] == null ? null : DateTime.parse(json["start"]),
        qty: json["qty"] == null ? null : json["qty"],
        status: json["status"] == null ? null : json["status"],
        date: json["date"] == null ? null : Date.fromJson(json["date"]),
        product: json["product"] == null
            ? null
            : List<SubscriptionProduct>.from(
                json["product"].map((x) => SubscriptionProduct.fromJson(x))),
        address: json["address"] == null
            ? null
            : List<Map<String, String>>.from(json["address"].map((x) =>
                Map.from(x).map((k, v) =>
                    MapEntry<String, String>(k, v == null ? null : v)))),
      );

  Map<String, dynamic> toJson() => {
        "id": id == null ? null : id,
        "startdate": startdate == null
            ? null
            : "${startdate?.year.toString().padLeft(4, '0')}-${startdate?.month.toString().padLeft(2, '0')}-${startdate?.day.toString().padLeft(2, '0')}",
        "stopdate": stopdate == null ? null : stopdate,
        "created": created == null
            ? null
            : "${created?.year.toString().padLeft(4, '0')}-${created?.month.toString().padLeft(2, '0')}-${created?.day.toString().padLeft(2, '0')}",
        "updated": updated == null ? null : updated,
        "adid": adid == null ? null : adid,
        "start": start == null
            ? null
            : "${start?.year.toString().padLeft(4, '0')}-${start?.month.toString().padLeft(2, '0')}-${start?.day.toString().padLeft(2, '0')}",
        "qty": qty == null ? null : qty,
        "status": status == null ? null : status,
        "date": date == null ? null : date!.toJson(),
        "product": product == null
            ? null
            : List<dynamic>.from(product!.map((x) => x.toJson())),
        "address": address == null
            ? null
            : List<dynamic>.from(address!.map((x) => Map.from(x!).map(
                (k, v) => MapEntry<String, dynamic>(k, v == null ? null : v)))),
      };
}

class Date {
  Date({
    this.startdate,
    this.stopdate,
    this.created,
    this.updated,
  });

  DateTime? startdate;
  String? stopdate;
  DateTime? created;
  String? updated;

  factory Date.fromJson(Map<String, dynamic> json) => Date(
        startdate: json["startdate"] == null
            ? null
            : DateTime.parse(json["startdate"]),
        stopdate: json["stopdate"] == null ? null : json["stopdate"],
        created:
            json["created"] == null ? null : DateTime.parse(json["created"]),
        updated: json["updated"] == null ? null : json["updated"],
      );

  Map<String, dynamic> toJson() => {
        "startdate": startdate == null
            ? null
            : "${startdate?.year.toString().padLeft(4, '0')}-${startdate?.month.toString().padLeft(2, '0')}-${startdate?.day.toString().padLeft(2, '0')}",
        "stopdate": stopdate == null ? null : stopdate,
        "created": created == null
            ? null
            : "${created?.year.toString().padLeft(4, '0')}-${created?.month.toString().padLeft(2, '0')}-${created?.day.toString().padLeft(2, '0')}",
        "updated": updated == null ? null : updated,
      };
}

class SubscriptionProduct {
  SubscriptionProduct({
    this.id,
    this.sid,
    this.pid,
    this.quantity,
    this.frequency,
    this.product,
    this.days,
    this.modify,
  });

  String? id;
  String? sid;
  String? pid;
  String? quantity;
  String? frequency;
  String? product;
  List<int?>? days;
  List<int?>? modify;

  factory SubscriptionProduct.fromJson(Map<String, dynamic> json) =>
      SubscriptionProduct(
        id: json["id"] == null ? null : json["id"],
        sid: json["sid"] == null ? null : json["sid"],
        pid: json["pid"] == null ? null : json["pid"],
        quantity: json["quantity"] == null ? null : json["quantity"],
        frequency: json["frequency"] == null ? null : json["frequency"],
        product: json["product"] == null ? null : json["product"],
        days: json["days"] == null
            ? null
            : List<int>.from(json["days"].map((x) => x)),
        modify: json["modify"] == null
            ? null
            : List<int>.from(json["modify"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id == null ? null : id,
        "sid": sid == null ? null : sid,
        "pid": pid == null ? null : pid,
        "quantity": quantity == null ? null : quantity,
        "frequency": frequency == null ? null : frequency,
        "product": product == null ? null : product,
        "days": days == null ? null : List<dynamic>.from(days!.map((x) => x)),
        "modify":
            modify == null ? null : List<dynamic>.from(modify!.map((x) => x)),
      };
}
