import 'dart:convert';

AfPayload afPayloadFromJson(String str) => AfPayload.fromJson(json.decode(str));

String? afPayloadToJson(AfPayload data) => json.encode(data.toJson());

class AfPayload {
  AfPayload({
    this.mediaSource,
    this.campaign,
    this.hello,
    this.isDeferred,
  });

  String? mediaSource;
  String? campaign;
  String? hello;
  bool? isDeferred;

  factory AfPayload.fromJson(Map<String, dynamic> json) => AfPayload(
        mediaSource: json["media_source"],
        campaign: json["campaign"],
        hello: json["hello"],
        isDeferred: json["is_deferred"],
      );

  Map<String, dynamic> toJson() => {
        "media_source": mediaSource,
        "campaign": campaign,
        "hello": hello,
        "is_deferred": isDeferred,
      };
}
