import 'dart:convert';

TransactionModel transactionModelFromJson(String str) =>
    TransactionModel.fromJson(json.decode(str));

String transactionModelToJson(TransactionModel data) =>
    json.encode(data.toJson());

class TransactionModel {
  TransactionModel({
    this.id,
    this.cid,
    this.amount,
  });

  String? id;
  String? cid;
  String? amount;

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      TransactionModel(
        id: json["id"],
        cid: json["cid"],
        amount: json["amount"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "cid": cid,
        "amount": amount,
      };
}
