import 'dart:convert';

CheckBasket checkBasketFromJson(String str) =>
    CheckBasket.fromJson(json.decode(str));

String? checkBasketToJson(CheckBasket data) => json.encode(data.toJson());

class CheckBasket {
  CheckBasket({
    this.product,
  });

  List<String?>? product;

  factory CheckBasket.fromJson(Map<String?, dynamic> json) => CheckBasket(
        product: json["product"] == null
            ? null
            : List<String?>.from(json["product"].map((x) => x)),
      );

  Map<String?, dynamic> toJson() => {
        "product":
            product == null ? null : List<dynamic>.from(product!.map((x) => x)),
      };
}
