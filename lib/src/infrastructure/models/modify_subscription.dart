import 'dart:convert';

ModifySubscription modifySubscriptionFromJson(String str) =>
    ModifySubscription.fromJson(json.decode(str));

String modifySubscriptionToJson(ModifySubscription data) =>
    json.encode(data.toJson());

class ModifySubscription {
  ModifySubscription({
    this.id,
    this.cid,
    this.adid,
    this.startdate,
    this.stopdate,
    this.schedule,
    this.type,
    this.status,
    this.sid,
    this.pid,
    this.quantity,
    this.frequency,
    this.sun,
    this.mon,
    this.tue,
    this.wed,
    this.thu,
    this.fri,
    this.sat,
    this.vacationStatus,
  });

  String? id;
  String? cid;
  String? adid;
  String? startdate;
  String? stopdate;
  String? schedule;
  String? type;
  String? status;
  String? sid;
  String? pid;
  String? quantity;
  String? frequency;
  String? sun;
  String? mon;
  String? tue;
  String? wed;
  String? thu;
  String? fri;
  String? sat;
  String? vacationStatus;

  factory ModifySubscription.fromJson(Map<String, dynamic> json) =>
      ModifySubscription(
        id: json["id"] == null ? null : json["id"],
        cid: json["cid"] == null ? null : json["cid"],
        adid: json["adid"] == null ? null : json["adid"],
        startdate: json["startdate"] == null ? null : json["startdate"],
        stopdate: json["stopdate"] == null ? null : json["stopdate"],
        schedule: json["schedule"] == null ? null : json["schedule"],
        type: json["type"] == null ? null : json["type"],
        status: json["status"] == null ? null : json["status"],
        sid: json["sid"] == null ? null : json["sid"],
        pid: json["pid"] == null ? null : json["pid"],
        quantity: json["quantity"] == null ? null : json["quantity"],
        frequency: json["frequency"] == null ? null : json["frequency"],
        sun: json["sun"] == null ? null : json["sun"],
        mon: json["mon"] == null ? null : json["mon"],
        tue: json["tue"] == null ? null : json["tue"],
        wed: json["wed"] == null ? null : json["wed"],
        thu: json["thu"] == null ? null : json["thu"],
        fri: json["fri"] == null ? null : json["fri"],
        sat: json["sat"] == null ? null : json["sat"],
        vacationStatus:
            json["vacation_status"] == null ? null : json["vacation_status"],
      );

  Map<String, dynamic> toJson() => {
        "id": id == null ? null : id,
        "cid": cid == null ? null : cid,
        "adid": adid == null ? null : adid,
        "startdate": startdate == null ? null : startdate,
        "stopdate": stopdate == null ? null : stopdate,
        "schedule": schedule == null ? null : schedule,
        "type": type == null ? null : type,
        "status": status == null ? null : status,
        "sid": sid == null ? null : sid,
        "pid": pid == null ? null : pid,
        "quantity": quantity == null ? null : quantity,
        "frequency": frequency == null ? null : frequency,
        "sun": sun == null ? null : sun,
        "mon": mon == null ? null : mon,
        "tue": tue == null ? null : tue,
        "wed": wed == null ? null : wed,
        "thu": thu == null ? null : thu,
        "fri": fri == null ? null : fri,
        "sat": sat == null ? null : sat,
        "vacation_status": vacationStatus == null ? null : vacationStatus,
      };
}
