import 'dart:convert';

RecommendModel recommendModelFromJson(String str) =>
    RecommendModel.fromJson(json.decode(str));

String recommendModelToJson(RecommendModel data) => json.encode(data.toJson());

class RecommendModel {
  RecommendModel({
    this.product,
  });

  List<String>? product;

  factory RecommendModel.fromJson(Map<String, dynamic> json) => RecommendModel(
        product: json["product"] == null
            ? null
            : List<String>.from(json["product"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "product":
            product == null ? null : List<dynamic>.from(product!.map((x) => x)),
      };
}
