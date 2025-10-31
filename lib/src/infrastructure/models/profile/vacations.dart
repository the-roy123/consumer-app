import 'dart:convert';

Vacations vacationsFromJson(String str) => Vacations.fromJson(json.decode(str));

String vacationsToJson(Vacations data) => json.encode(data.toJson());

class Vacations {
  Vacations({
    this.fromdate,
    this.todate,
  });

  DateTime? fromdate;
  DateTime? todate;

  factory Vacations.fromJson(Map<String, dynamic> json) => Vacations(
        fromdate:
            json["fromdate"] == "" ? null : DateTime.parse(json["fromdate"]),
        todate: json["todate"] == "" ? null : DateTime.parse(json["todate"]),
      );

  Map<String, dynamic> toJson() => {
        "fromdate": fromdate == null
            ? null
            : "${fromdate?.year.toString().padLeft(4, '0')}-${fromdate?.month.toString().padLeft(2, '0')}-${fromdate?.day.toString().padLeft(2, '0')}",
        "todate": todate == null
            ? null
            : "${todate?.year.toString().padLeft(4, '0')}-${todate?.month.toString().padLeft(2, '0')}-${todate?.day.toString().padLeft(2, '0')}",
      };
}
