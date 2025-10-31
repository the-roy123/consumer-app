class EasebuzzResult {
  EasebuzzResult({
    required this.params,
    required this.status,
    required this.key,
    required this.accessKey,
  });
  late final Params params;
  late final int status;
  late final String key;
  late final String accessKey;

  EasebuzzResult.fromJson(Map<String, dynamic> json) {
    params = Params.fromJson(json['params']);
    status = json['status'];
    key = json['key'];
    accessKey = json['access_key'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['params'] = params.toJson();
    _data['status'] = status;
    _data['key'] = key;
    _data['access_key'] = accessKey;
    return _data;
  }
}

class Params {
  Params({
    required this.txnid,
    required this.amount,
    required this.firstname,
    required this.email,
    required this.phone,
    required this.productinfo,
    required this.udf1,
    this.udf2,
    required this.surl,
    required this.furl,
  });
  late final String txnid;
  late final String amount;
  late final String firstname;
  late final String email;
  late final String phone;
  late final String productinfo;
  late final String udf1;
  late final Null udf2;
  late final String surl;
  late final String furl;

  Params.fromJson(Map<String, dynamic> json) {
    txnid = json['txnid'];
    amount = json['amount'];
    firstname = json['firstname'];
    email = json['email'];
    phone = json['phone'];
    productinfo = json['productinfo'];
    udf1 = json['udf1'];
    udf2 = null;
    surl = json['surl'];
    furl = json['furl'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['txnid'] = txnid;
    _data['amount'] = amount;
    _data['firstname'] = firstname;
    _data['email'] = email;
    _data['phone'] = phone;
    _data['productinfo'] = productinfo;
    _data['udf1'] = udf1;
    _data['udf2'] = udf2;
    _data['surl'] = surl;
    _data['furl'] = furl;
    return _data;
  }
}
