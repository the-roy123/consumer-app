import 'dart:convert';

List<FaqModel> faqModelFromJson(String str) =>
    List<FaqModel>.from(json.decode(str).map((x) => FaqModel.fromJson(x)));

String? faqModelToJson(List<FaqModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class FaqModel {
  FaqModel({
    this.title,
    this.content,
  });

  String? title;
  List<Content?>? content;

  factory FaqModel.fromJson(Map<String, dynamic> json) => FaqModel(
        title: json["title"] == null ? null : json["title"],
        content: json["content"] == null
            ? null
            : List<Content>.from(
                json["content"].map((x) => Content.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "title": title == null ? null : title,
        "content": content == null
            ? null
            : List<dynamic>.from(content!.map((x) => x!.toJson())),
      };
}

class Content {
  Content({
    this.header,
    this.body,
    this.path,
    this.button,
  });

  String? header;
  String? body;
  String? path;
  String? button;

  factory Content.fromJson(Map<String, dynamic> json) => Content(
        header: json["header"] == null ? null : json["header"],
        body: json["body"] == null ? null : json["body"],
        path: json["path"] == null ? null : json["path"],
        button: json["button"] == null ? null : json["button"],
      );

  Map<String, dynamic> toJson() => {
        "header": header == null ? null : header,
        "body": body == null ? null : body,
        "path": path == null ? null : path,
        "button": button == null ? null : button,
      };
}
