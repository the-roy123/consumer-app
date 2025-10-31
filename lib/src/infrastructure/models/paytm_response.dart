class PaytmResult {
  final String orderId;
  final String mId;
  final String txnId;
  final String txnAmount;
  final String paymentMode;
  final String currency;
  final String txnDate;
  final String status;
  final String respCode;
  final String respMsg;
  final String gatewayName;
  final String bankTxnId;
  final String checksumHash;

  PaytmResult({
    required this.orderId,
    required this.mId,
    required this.txnId,
    required this.txnAmount,
    required this.paymentMode,
    required this.currency,
    required this.txnDate,
    required this.status,
    required this.respCode,
    required this.respMsg,
    required this.gatewayName,
    required this.bankTxnId,
    required this.checksumHash,
  });

  factory PaytmResult.fromJson(Map<String, dynamic> json) {
    return PaytmResult(
      orderId: json['ORDERID'],
      mId: json['MID'],
      txnId: json['TXNID'],
      txnAmount: json['TXNAMOUNT'],
      paymentMode: json['PAYMENTMODE'],
      currency: json['CURRENCY'],
      txnDate: json['TXNDATE'],
      status: json['STATUS'],
      respCode: json['RESPCODE'],
      respMsg: json['RESPMSG'],
      gatewayName: json['GATEWAYNAME'],
      bankTxnId: json['BANKTXNID'],
      checksumHash: json['CHECKSUMHASH'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ORDERID': this.orderId,
      'MID': this.mId,
      'TXNID': this.txnId,
      'TXNAMOUNT': this.txnAmount,
      'PAYMENTMODE': this.paymentMode,
      'CURRENCY': this.currency,
      'TXNDATE': this.txnDate,
      'STATUS': this.status,
      'RESPCODE': this.respCode,
      'RESPMSG': this.respMsg,
      'GATEWAYNAME': this.gatewayName,
      'BANKTXNID': this.bankTxnId,
      'CHECKSUMHASH': this.checksumHash,
    };
  }
}
