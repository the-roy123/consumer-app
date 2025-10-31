import 'dart:convert';

WalletBalance walletBalanceFromJson(String str) =>
    WalletBalance.fromJson(json.decode(str));

String? walletBalanceToJson(WalletBalance data) => json.encode(data.toJson());

class WalletBalance {
  WalletBalance({
    this.balance,
    this.cid,
    this.name,
    this.email,
    this.cno,
    this.cashfreeAppId,
    this.paytmMid,
    this.activeGateway,
    this.paytmCode,
    this.razorPayKey,
    this.bgColor,
    this.textColor,
    this.monthlyValue,
    this.cashbacks,
    this.unScratched,
    this.chip,
    this.discounts,
    this.gatewayDesc,
    this.logo,
    this.order,
    this.activateCoupon,
    this.doj,
    this.scratchAmount = 0,
  });

  String? balance;
  String? cid;
  String? name;
  String? email;
  String? cno;
  String? cashfreeAppId;
  String? paytmMid;
  String? razorPayKey;
  List<String?>? activeGateway;
  String? paytmCode;
  String? bgColor;
  String? textColor;
  String? monthlyValue;
  String? cashbacks;
  String? unScratched;
  List<int?>? chip;
  List<String?>? discounts;
  List<String?>? gatewayDesc;
  List<String?>? logo;
  String? order;
  String? activateCoupon;
  String? doj;
  int scratchAmount;

  factory WalletBalance.fromJson(Map<String, dynamic> json) => WalletBalance(
        balance: json["balance"] == null ? null : json["balance"],
        cid: json["cid"] == null ? null : json["cid"],
        name: json["name"] == null ? null : json["name"],
        email: json["email"] == null ? null : json["email"],
        cno: json["cno"] == null ? null : json["cno"],
        cashfreeAppId:
            json["cashfreeAppId"] == null ? null : json["cashfreeAppId"],
        paytmMid: json["paytmMid"] == null ? null : json["paytmMid"],
        razorPayKey: json["razorPayKey"] == null ? null : json["razorPayKey"],
        activeGateway: json["activeGateway"] == null
            ? null
            : List<String>.from(json["activeGateway"].map((x) => x)),
        paytmCode: json["paytmCode"] == null ? null : json["paytmCode"],
        bgColor: json["bgColor"] == null ? null : json["bgColor"],
        textColor: json["textColor"] == null ? null : json["textColor"],
        monthlyValue:
            json["monthlyValue"] == null ? null : json["monthlyValue"],
        cashbacks: json["cashbacks"] == null ? null : json["cashbacks"],
        unScratched: json["unScratched"] == null ? null : json["unScratched"],
        chip: json["chip"] == null
            ? null
            : List<int>.from(json["chip"].map((x) => x)),
        discounts: json["discounts"] == null
            ? null
            : List<String>.from(json["discounts"].map((x) => x)),
        gatewayDesc: json["gatewayDesc"] == null
            ? null
            : List<String>.from(json["gatewayDesc"].map((x) => x)),
        logo: json["logo"] == null
            ? null
            : List<String>.from(json["logo"].map((x) => x)),
        order: json["order"] == null ? null : json["order"],
        activateCoupon:
            json["activateCoupon"] == null ? null : json["activateCoupon"],
        doj: json["doj"] == null ? null : json["doj"],
        scratchAmount: json['scratchAmount'] ?? 50,
      );

  Map<String, dynamic> toJson() => {
        "balance": balance == null ? null : balance,
        "cid": cid == null ? null : cid,
        "name": name == null ? null : name,
        "email": email == null ? null : email,
        "cno": cno == null ? null : cno,
        "cashfreeAppId": cashfreeAppId == null ? null : cashfreeAppId,
        "paytmMid": paytmMid == null ? null : paytmMid,
        "razorPayKey": paytmMid == null ? null : razorPayKey,
        "activeGateway": activeGateway == null
            ? null
            : List<dynamic>.from(activeGateway!.map((x) => x)),
        "paytmCode": paytmCode == null ? null : paytmCode,
        "bgColor": bgColor == null ? null : bgColor,
        "textColor": textColor == null ? null : textColor,
        "monthlyValue": monthlyValue == null ? null : monthlyValue,
        "cashbacks": cashbacks == null ? null : cashbacks,
        "unScratched": unScratched == null ? null : unScratched,
        "chip": chip == null ? null : List<dynamic>.from(chip!.map((x) => x)),
        "discounts": discounts == null
            ? null
            : List<dynamic>.from(discounts!.map((x) => x)),
        "gatewayDesc": gatewayDesc == null
            ? null
            : List<dynamic>.from(gatewayDesc!.map((x) => x)),
        "logo": logo == null ? null : List<dynamic>.from(logo!.map((x) => x)),
        "order": order == null ? null : order,
        "activateCoupon": activateCoupon == null ? null : activateCoupon,
        'scratchAmount': scratchAmount,
      };
}
