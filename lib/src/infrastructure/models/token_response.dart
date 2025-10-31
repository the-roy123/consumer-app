import 'dart:convert';

CfTokenResponse cfTokenResponseFromJson(String str) =>
    CfTokenResponse.fromJson(json.decode(str));

String cfTokenResponseToJson(CfTokenResponse data) =>
    json.encode(data.toJson());

class CfTokenResponse {
  CfTokenResponse(
      {this.status, this.message, this.cftoken, this.paymentSessionId});

  String? status;
  String? message;
  String? cftoken;
  String? paymentSessionId;

  factory CfTokenResponse.fromJson(Map<String, dynamic> json) =>
      CfTokenResponse(
        status: json["status"],
        message: json["message"],
        cftoken: json["cftoken"],
        paymentSessionId: json["payment_session_id"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "cftoken": cftoken,
        "paymentSessionId": paymentSessionId
      };
}
