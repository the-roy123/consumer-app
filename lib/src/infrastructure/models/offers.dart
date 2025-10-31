import 'dart:convert';

Offers offersFromJson(String str) => Offers.fromJson(json.decode(str));

String offersToJson(Offers data) => json.encode(data.toJson());

class Offers {
  Offers({
    this.offers,
  });

  List<Offer?>? offers;

  factory Offers.fromJson(Map<String, dynamic> json) => Offers(
        offers: json["offers"] == null
            ? null
            : List<Offer>.from(json["offers"].map((x) => Offer.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "offers": offers == null
            ? null
            : List<dynamic>.from(offers!.map((x) => x!.toJson())),
      };
}

class Offer {
  Offer({
    this.id,
    this.name,
    this.link,
    this.icon,
    this.target,
    this.status,
    this.datetime,
    this.description,
    this.title,
    this.type,
    this.visiblegids,
    this.startDate,
    this.expiryDate,
    this.position,
  });

  String? id;
  String? name;
  String? link;
  String? icon;
  String? target;
  String? status;
  DateTime? datetime;
  String? description;
  String? title;
  List<String?>? type;
  String? visiblegids;
  DateTime? startDate;
  DateTime? expiryDate;
  Position? position;

  factory Offer.fromJson(Map<String, dynamic> json) => Offer(
        id: json["id"] == null ? null : json["id"],
        name: json["name"] == null ? null : json["name"],
        link: json["link"] == null ? null : json["link"],
        icon: json["icon"] == null ? null : json["icon"],
        target: json["target"] == null ? null : json["target"],
        status: json["status"] == null ? null : json["status"],
        datetime:
            json["datetime"] == null ? null : DateTime.parse(json["datetime"]),
        description: json["description"] == null ? null : json["description"],
        title: json["title"] == null ? null : json["title"],
        type: json["type"] == null
            ? null
            : List<String>.from(json["type"].map((x) => x)),
        visiblegids: json["visiblegids"] == null ? null : json["visiblegids"],
        startDate: json["start_date"] == null
            ? null
            : DateTime.parse(json["start_date"]),
        expiryDate: json["expiry_date"] == null
            ? null
            : DateTime.parse(json["expiry_date"]),
        position: json["position"] == null ? null : Position.fromJson(json["position"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id == null ? null : id,
        "name": name == null ? null : name,
        "link": link == null ? null : link,
        "icon": icon == null ? null : icon,
        "target": target == null ? null : target,
        "status": status == null ? null : status,
        "datetime": datetime == null ? null : datetime!.toIso8601String(),
        "description": description == null ? null : description,
        "title": title == null ? null : title,
        "type": type == null ? null : List<dynamic>.from(type!.map((x) => x)),
        "visiblegids": visiblegids == null ? null : visiblegids,
        "start_date": startDate == null
            ? null
            : startDate!.toIso8601String().split('T')[0],
        "expiry_date": expiryDate == null
            ? null
            : expiryDate!.toIso8601String().split('T')[0],
        "position": position== null ? null : position!.toJson(),
      };
}

// class TC {
//   TC({
//     this.link,
//     this.position,
//   });

//   String? link;
//   Position? position;

//   factory TC.fromJson(Map<String, dynamic> json) => TC(
//         link: json["link"] == null ? null : json["link"],
//         position: json["position"] == null
//             ? null
//             : Position.fromJson(json["position"]),
//       );

//   Map<String, dynamic> toJson() => {
//         "link": link == null ? null : link,
//         "position": position == null ? null : position!.toJson(),
//       };
// }

class Position {
  Position({
    this.top,
    this.left,
    this.right,
    this.bottom,
  });

  int? top;
  int? left;
  int? right;
  int? bottom;

  factory Position.fromJson(Map<String, dynamic> json) => Position(
        top: json["top"] == null ? null : json["top"],
        left: json["left"] == null ? null : json["left"],
        right: json["right"] == null ? null : json["right"],
        bottom: json["bottom"] == null ? null : json["bottom"],
      );

  Map<String, dynamic> toJson() => {
        "top": top == null ? null : top,
        "left": left == null ? null : left,
        "right": right == null ? null : right,
        "bottom": bottom == null ? null : bottom,
      };
}
