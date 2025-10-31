import 'dart:convert';

Coupons couponsFromJson(String str) => Coupons.fromJson(json.decode(str));

String? couponsToJson(Coupons data) => json.encode(data.toJson());

class Coupons {
  Coupons({
    this.coupon,
    this.status,
    this.msg,
    this.minimumAmount,
    this.minMsg,
  });

  String? coupon;
  String? status;
  String? msg;
  String? minimumAmount;
  String? minMsg;

  factory Coupons.fromJson(Map<String, dynamic> json) => Coupons(
        coupon: json["coupon"] == null ? null : json["coupon"],
        status: json["status"] == null ? null : json["status"],
        msg: json["msg"] == null ? null : json["msg"],
        minimumAmount:
            json["minimumAmount"] == null ? null : json["minimumAmount"],
        minMsg: json["minMsg"] == null ? null : json["minMsg"],
      );

  Map<String, dynamic> toJson() => {
        "coupon": coupon == null ? null : coupon,
        "status": status == null ? null : status,
        "msg": msg == null ? null : msg,
        "minimumAmount": minimumAmount == null ? null : minimumAmount,
        "minMsg": minMsg == null ? null : minMsg,
      };
}
