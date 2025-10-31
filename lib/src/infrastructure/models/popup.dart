// To parse this JSON data, do
//
//     final popup = popupFromJson(jsonString);

import 'dart:convert';

Popup popupFromJson(String str) => Popup.fromJson(json.decode(str));

String popupToJson(Popup data) => json.encode(data.toJson());

class Popup {
  Popup({
    this.head,
    this.body,
    this.footer,
  });

  Head? head;
  Body? body;
  Footer? footer;

  factory Popup.fromJson(Map<String, dynamic> json) => Popup(
        head: Head.fromJson(json["head"]),
        body: Body.fromJson(json["body"]),
        footer: Footer.fromJson(json["footer"]),
      );

  Map<String, dynamic> toJson() => {
        "head": head!.toJson(),
        "body": body!.toJson(),
        "footer": footer!.toJson(),
      };
}

class Body {
  Body({
    this.title,
    this.description,
    this.type,
  });

  String? title;
  String? description;
  String? type;

  factory Body.fromJson(Map<String, dynamic> json) => Body(
        title: json["title"],
        description: json["description"],
        type: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "description": description,
      };
}

class Footer {
  Footer({
    this.type,
    this.text,
    this.path,
    this.args,
  });

  String? type;
  String? text;
  String? path;
  String? args;

  factory Footer.fromJson(Map<String, dynamic> json) => Footer(
        type: json["type"],
        text: json["text"],
        path: json["path"],
        args: json["args"],
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "text": text,
        "path": path,
      };
}

class Head {
  Head({
    this.type,
    this.item,
  });

  String? type;
  String? item;

  factory Head.fromJson(Map<String, dynamic> json) => Head(
        type: json["type"],
        item: json["item"],
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "item": item,
      };
}
