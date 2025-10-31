import 'dart:convert';

SubscriptionWeekly subscriptionWeeklyFromJson(String str) =>
    SubscriptionWeekly.fromJson(json.decode(str));

String subscriptionWeeklyToJson(SubscriptionWeekly data) =>
    json.encode(data.toJson());

class SubscriptionWeekly {
  SubscriptionWeekly({
    this.subscriptions,
    this.count,
    this.week,
  });

  Subscriptions? subscriptions;
  int? count;
  Week? week;

  factory SubscriptionWeekly.fromJson(Map<String, dynamic> json) =>
      SubscriptionWeekly(
        subscriptions: Subscriptions.fromJson(json["subscriptions"]),
        count: json["count"],
        week: Week.fromJson(json["week"]),
      );

  Map<String, dynamic> toJson() => {
        "subscriptions": subscriptions!.toJson(),
        "count": count,
        "week": week!.toJson(),
      };
}

class Subscriptions {
  Subscriptions({
    this.sun,
    this.mon,
    this.tue,
    this.wed,
    this.thu,
    this.fri,
    this.sat,
  });

  List<WeekDay?>? sun;
  List<WeekDay?>? mon;
  List<WeekDay?>? tue;
  List<WeekDay?>? wed;
  List<WeekDay?>? thu;
  List<WeekDay?>? fri;
  List<WeekDay?>? sat;

  factory Subscriptions.fromJson(Map<String, dynamic> json) => Subscriptions(
        sun: json["Sun"] == null
            ? null
            : List<WeekDay>.from(json["Sun"].map((x) => WeekDay.fromJson(x))),
        mon: json["Mon"] == null
            ? null
            : List<WeekDay>.from(json["Mon"].map((x) => WeekDay.fromJson(x))),
        tue: json["Tue"] == null
            ? null
            : List<WeekDay>.from(json["Tue"].map((x) => WeekDay.fromJson(x))),
        wed: json["Wed"] == null
            ? null
            : List<WeekDay>.from(json["Wed"].map((x) => WeekDay.fromJson(x))),
        thu: json["Thu"] == null
            ? null
            : List<WeekDay>.from(json["Thu"].map((x) => WeekDay.fromJson(x))),
        fri: json["Fri"] == null
            ? null
            : List<WeekDay>.from(json["Fri"].map((x) => WeekDay.fromJson(x))),
        sat: json["Sat"] == null
            ? null
            : List<WeekDay>.from(json["Sat"].map((x) => WeekDay.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "Sun": sun == null
            ? null
            : List<dynamic>.from(sun!.map((x) => x!.toJson())),
        "Mon": mon == null
            ? null
            : List<dynamic>.from(mon!.map((x) => x!.toJson())),
        "Tue": tue == null
            ? null
            : List<dynamic>.from(tue!.map((x) => x!.toJson())),
        "Wed": wed == null
            ? null
            : List<dynamic>.from(wed!.map((x) => x!.toJson())),
        "Thu": thu == null
            ? null
            : List<dynamic>.from(thu!.map((x) => x!.toJson())),
        "Fri": fri == null
            ? null
            : List<dynamic>.from(fri!.map((x) => x!.toJson())),
        "Sat": sat == null
            ? null
            : List<dynamic>.from(sat!.map((x) => x!.toJson())),
      };
}

class WeekDay {
  WeekDay({
    this.sid,
    this.frequency,
    this.date,
    this.vacationStatus,
    this.id,
    this.qty,
  });

  String? sid;
  String? frequency;
  DateTime? date;
  String? vacationStatus;
  String? id;
  String? qty;

  factory WeekDay.fromJson(Map<String, dynamic> json) => WeekDay(
        sid: json["sid"] == null ? null : json["sid"],
        frequency: json["frequency"] == null ? null : json["frequency"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        vacationStatus:
            json["vacation_status"] == null ? null : json["vacation_status"],
        id: json["id"] == null ? null : json["id"],
        qty: json["qty"] == null ? null : json["qty"],
      );

  Map<String, dynamic> toJson() => {
        "sid": sid == null ? null : sid,
        "frequency": frequency == null ? null : frequency,
        "date": date == null
            ? null
            : "${date?.year.toString().padLeft(4, '0')}-${date?.month.toString().padLeft(2, '0')}-${date?.day.toString().padLeft(2, '0')}",
        "vacation_status": vacationStatus == null ? null : vacationStatus,
        "id": id == null ? null : id,
        "qty": qty == null ? null : qty,
      };
}

class Week {
  Week({
    this.sun,
    this.mon,
    this.tue,
    this.wed,
    this.thu,
    this.fri,
    this.sat,
  });

  DateTime? sun;
  DateTime? mon;
  DateTime? tue;
  DateTime? wed;
  DateTime? thu;
  DateTime? fri;
  DateTime? sat;

  factory Week.fromJson(Map<String, dynamic> json) => Week(
        sun: DateTime.parse(json["Sun"]),
        mon: DateTime.parse(json["Mon"]),
        tue: DateTime.parse(json["Tue"]),
        wed: DateTime.parse(json["Wed"]),
        thu: DateTime.parse(json["Thu"]),
        fri: DateTime.parse(json["Fri"]),
        sat: DateTime.parse(json["Sat"]),
      );

  Map<String, dynamic> toJson() => {
        "Sun":
            "${sun?.year.toString().padLeft(4, '0')}-${sun?.month.toString().padLeft(2, '0')}-${sun?.day.toString().padLeft(2, '0')}",
        "Mon":
            "${mon?.year.toString().padLeft(4, '0')}-${mon?.month.toString().padLeft(2, '0')}-${mon?.day.toString().padLeft(2, '0')}",
        "Tue":
            "${tue?.year.toString().padLeft(4, '0')}-${tue?.month.toString().padLeft(2, '0')}-${tue?.day.toString().padLeft(2, '0')}",
        "Wed":
            "${wed?.year.toString().padLeft(4, '0')}-${wed?.month.toString().padLeft(2, '0')}-${wed?.day.toString().padLeft(2, '0')}",
        "Thu":
            "${thu?.year.toString().padLeft(4, '0')}-${thu?.month.toString().padLeft(2, '0')}-${thu?.day.toString().padLeft(2, '0')}",
        "Fri":
            "${fri?.year.toString().padLeft(4, '0')}-${fri?.month.toString().padLeft(2, '0')}-${fri?.day.toString().padLeft(2, '0')}",
        "Sat":
            "${sat?.year.toString().padLeft(4, '0')}-${sat?.month.toString().padLeft(2, '0')}-${sat?.day.toString().padLeft(2, '0')}",
      };
}
