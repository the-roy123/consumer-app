import 'dart:convert';

Notifications notificationsFromJson(String str) =>
    Notifications.fromJson(json.decode(str));

String notificationsToJson(Notifications data) => json.encode(data.toJson());

class Notifications {
  Notifications({
    this.notifications,
  });

  List<Notificationss?>? notifications;

  factory Notifications.fromJson(Map<String, dynamic> json) => Notifications(
        notifications: json["notifications"] == null
            ? null
            : List<Notificationss>.from(
                json["notifications"].map((x) => Notificationss.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "notifications": notifications == null
            ? null
            : List<dynamic>.from(notifications!.map((x) => x!.toJson())),
      };
}

class Notificationss {
  Notificationss({
    this.id,
    this.datetime,
    this.message,
  });

  String? id;
  DateTime? datetime;
  String? message;

  factory Notificationss.fromJson(Map<String, dynamic> json) => Notificationss(
        id: json["id"] == null ? null : json["id"],
        datetime:
            json["datetime"] == null ? null : DateTime.parse(json["datetime"]),
        message: json["message"] == null ? null : json["message"],
      );

  Map<String, dynamic> toJson() => {
        "id": id == null ? null : id,
        "datetime": datetime == null ? null : datetime!.toIso8601String(),
        "message": message == null ? null : message,
      };
}
