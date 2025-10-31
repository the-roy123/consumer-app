class AddressConfigModel {
  int? responseCode;
  String? responseMsg;
  Responses? response;

  AddressConfigModel({this.responseCode, this.responseMsg, this.response});

  AddressConfigModel.fromJson(Map<String, dynamic> json) {
    responseCode = json['ResponseCode'];
    responseMsg = json['ResponseMsg'];
    response = json['response'] != null
        ? new Responses.fromJson(json['response'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ResponseCode'] = this.responseCode;
    data['ResponseMsg'] = this.responseMsg;
    if (this.response != null) {
      data['response'] = this.response!.toJson();
    }
    return data;
  }
}

class Responses {
  int? productId;
  String? customerNumber;

  Responses({this.productId, this.customerNumber});

  Responses.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'];
    customerNumber = json['customer_number']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['product_id'] = this.productId;
    data['customer_number'] = this.customerNumber;
    return data;
  }
}
