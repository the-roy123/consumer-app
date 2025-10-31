import 'dart:convert';

CfResultStatus cfResultStatusFromJson(String str) =>
    CfResultStatus.fromJson(json.decode(str));

String cfResultStatusToJson(CfResultStatus data) => json.encode(data.toJson());

class CfResultStatus {
  CfResultStatus({
    this.txStatus,
    this.orderAmount,
    this.paymentMode,
    this.orderId,
    this.txTime,
    this.signature,
    this.txMsg,
    this.type,
    // this.referenceId,
    this.doj,
    this.wonScratchCard
  });

  String? txStatus;
  String? orderAmount;
  String? paymentMode;
  String? orderId;
  String? txTime;
  String? signature;
  String? txMsg;
  String? type;
  String? referenceId;
  String? doj;
  bool? wonScratchCard;

factory CfResultStatus.fromJson(Map<String, dynamic> json) => CfResultStatus(
  txStatus: json["txStatus"] ?? null,
  orderAmount: json["orderAmount"] ?? null,
  paymentMode: json["paymentMode"] ?? null,
  orderId: json["orderId"] ?? null,
  txTime: json["txTime"] ?? null,
  signature: json["signature"] ?? null,
  txMsg: json["txMsg"] ?? null,
  type: json["type"] ?? null,
  // referenceId: json["referenceId"] ?? null,
);


  Map<String, dynamic> toJson() => {
        "txStatus": txStatus == null ? null : txStatus,
        "orderAmount": orderAmount == null ? null : orderAmount,
        "paymentMode": paymentMode == null ? null : paymentMode,
        "orderId": orderId == null ? null : orderId,
        "txTime": txTime == null ? null : txTime,
        "signature": signature == null ? null : signature,
        "txMsg": txMsg == null ? null : txMsg,
        "type": type == null ? null : type,
        // "referenceId": referenceId == null ? null : referenceId,
      };
}
