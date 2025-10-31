import 'dart:convert';

ProductCategory productCategoryFromJson(String str) =>
    ProductCategory.fromJson(json.decode(str));

String productCategoryToJson(ProductCategory data) =>
    json.encode(data.toJson());

class ProductCategory {
  ProductCategory({
    this.products,
    this.category,
    this.icons,
    this.regions,
  });

  List<Product>? products;
  List<Category>? category;
  List<String>? icons;
  List<String>? regions;

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      ProductCategory(
        products: json["products"] == null
            ? null
            : List<Product>.from(
                json["products"].map((x) => Product.fromJson(x))),
        category: json["category"] == null
            ? null
            : List<Category>.from(
                json["category"].map((x) => Category.fromJson(x))),
        icons: json["icons"] == null
            ? null
            : List<String>.from(json["icons"].map((x) => x)),
        regions: json["regions"] == null
            ? null
            : List<String>.from(json["regions"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "products": products == null
            ? null
            : List<dynamic>.from(products!.map((x) => x.toJson())),
        "category": category == null
            ? null
            : List<dynamic>.from(category!.map((x) => x.toJson())),
        "icons":
            icons == null ? null : List<dynamic>.from(icons!.map((x) => x)),
        "regions":
            regions == null ? null : List<dynamic>.from(regions!.map((x) => x)),
      };
}

class Category {
  Category({
    this.name,
    this.icon,
    this.products,
  });

  String? name;
  String? icon;
  List<Product>? products;

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        name: json["name"] == null ? null : json["name"],
        icon: json["icon"] == null ? null : json["icon"],
      );

  Map<String, dynamic> toJson() => {
        "name": name == null ? null : name,
        "icon": icon == null ? null : icon,
      };
}

class Product {
  Product(
      {this.rpid,
      this.id,
      this.name,
      this.pname,
      this.icon,
      this.category,
      this.description,
      this.package,
      this.price,
      this.view,
      this.gid,
      this.region,
      this.nutrition,
      this.isNew = false,
      this.isBundle = false,
      this.bundleProductIds = const [],
      this.baseprice = '0',
      this.nutritionUnit = '',
      this.maxQty = '100',
      this.categoryId = '0'});

  // int updatePrice = updatePrice();

  String? rpid;
  String? id;

  String? name;

  String? pname;

  String? icon;

  String? category;

  String? description;

  String? package;

  String? price;

  String? view;

  String? gid;

  String? region;

  Nutrition? nutrition;

  bool isNew;

  bool isBundle;

  List<String> bundleProductIds;

  String baseprice;
  String nutritionUnit;
  String categoryId;
  String maxQty;

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        rpid: json["rpid"] == null ? null : json["rpid"],
        id: json["id"] == null ? null : json["id"],
        name: json["name"] == null ? null : json["name"],
        pname: json["pname"] == null ? null : json["pname"],
        icon: json["icon"] == null ? null : json["icon"],
        category: json["category"] == null ? null : json["category"],
        description: json["description"] == null ? null : json["description"],
        package: json["package"] == null ? null : json["package"],
        price: json["price"] == null ? null : json["price"],
        view: json["view"] == null ? null : json["view"],
        gid: json["gid"] == null ? null : json["gid"],
        region: json["region"] == null ? null : json["region"],
        nutrition: json["nutrition"] == null
            ? null
            : Nutrition.fromJson(json["nutrition"]),
        isNew: json['isnew'] != null
            ? json['isnew'] == '0'
                ? false
                : true
            : false,
        isBundle: json['isbundle'] != null
            ? json['isbundle'] == '0'
                ? false
                : true
            : false,
        bundleProductIds:
            json['bundlepids'] != null ? getBundlePids(json['bundlepids']) : [],
        baseprice: json['baseprice'] ?? '0',
        nutritionUnit: json['nutritionunit'] ?? '',
        categoryId: json['category_id'] ?? '0',
        maxQty: json['max_quantity'] ?? '100',
      );

  static List<String> getBundlePids(dynamic bundlepids) {
    var _bundlepids = bundlepids as String;
    if (_bundlepids == '')
      return [];
    else
      return _bundlepids.split(',');
  }

  Map<String, dynamic> toJson() => {
        "rpid": rpid,
        "id": id,
        "name": name,
        "pname": pname,
        "icon": icon,
        "category": category,
        "description": description,
        "package": package,
        "price": price,
        "view": view,
        "gid": gid,
        "region": region,
        "nutrition": nutrition == null ? Nutrition() : nutrition!.toJson(),
        'isNew': isNew,
        'isbundle': isBundle,
        'bundlepids': bundleProductIds,
        'baseprice': baseprice,
        'nutritionunit': nutritionUnit,
        'category_id': categoryId,
        'max_quantity': maxQty,
      };
}

class Nutrition {
  Nutrition({
    this.pid,
    this.energyValue,
    this.protein,
    this.carbohydrateSugar,
    this.fat,
    this.calcium,
    this.cddedVitaminA,
    this.cddedVitaminD2,
    this.vitaminC,
    this.sodiumNa,
  });

  String? pid;

  String? energyValue;

  String? protein;

  String? carbohydrateSugar;

  String? fat;

  String? calcium;

  String? cddedVitaminA;

  String? cddedVitaminD2;

  String? vitaminC;

  String? sodiumNa;

  factory Nutrition.fromJson(Map<String, dynamic> json) => Nutrition(
        pid: json["pid"] == null ? null : json["pid"],
        energyValue: json["energy value"] == null ? null : json["energy value"],
        protein: json["protein"] == null ? null : json["protein"],
        carbohydrateSugar: json["carbohydrate(sugar)"] == null
            ? null
            : json["carbohydrate(sugar)"],
        fat: json["fat"] == null ? null : json["fat"],
        calcium: json["calcium"] == null ? null : json["calcium"],
        cddedVitaminA:
            json["cdded vitamin a"] == null ? null : json["cdded vitamin a"],
        cddedVitaminD2:
            json["cdded vitamin d2"] == null ? null : json["cdded vitamin d2"],
        vitaminC: json["vitamin c"] == null ? null : json["vitamin c"],
        sodiumNa: json["Sodium(Na)"] == null ? null : json["Sodium(Na)"],
      );

  Map<String, dynamic> toJson() => {
        "pid": pid == null ? null : pid,
        "energy value": energyValue == null ? null : energyValue,
        "protein": protein == null ? null : protein,
        "carbohydrate(sugar)":
            carbohydrateSugar == null ? null : carbohydrateSugar,
        "fat": fat == null ? null : fat,
        "calcium": calcium == null ? null : calcium,
        "cdded vitamin a": cddedVitaminA == null ? null : cddedVitaminA,
        "cdded vitamin d2": cddedVitaminD2 == null ? null : cddedVitaminD2,
        "vitamin c": vitaminC == null ? null : vitaminC,
        "Sodium(Na)": sodiumNa == null ? null : sodiumNa,
      };
}
