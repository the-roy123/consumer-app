import 'dart:convert';

List<ScratchCard> scratchCardFromJson(String str) => List<ScratchCard>.from(
    json.decode(str).map((x) => ScratchCard.fromJson(x)));

String scratchCardToJson(List<ScratchCard> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ScratchCard {
  ScratchCard({
    this.id,
    this.cid,
    this.amount,
    this.status,
    this.reason,
    this.offerDate,
    this.offerTime,
    this.region,
  });

  String? id;
  String? cid;
  String? amount;
  String? status;
  dynamic reason;
  dynamic offerDate;
  dynamic offerTime;
  dynamic region;

  factory ScratchCard.fromJson(Map<String, dynamic> json) => ScratchCard(
        id: json["id"] == null ? null : json["id"],
        cid: json["cid"] == null ? null : json["cid"],
        amount: json["amount"] == null ? null : json["amount"],
        status: json["status"] == null ? null : json["status"],
        reason: json["reason"],
        offerDate: json["offer_date"],
        offerTime: json["offer_time"],
        region: json["region"],
      );

  Map<String, dynamic> toJson() => {
        "id": id == null ? null : id,
        "cid": cid == null ? null : cid,
        "amount": amount == null ? null : amount,
        "status": status == null ? null : status,
        "reason": reason,
        "offer_date": offerDate,
        "offer_time": offerTime,
        "region": region,
      };
}
