// import 'dart:convert';

// import 'package:hive/hive.dart';
// part 'product_category.g.dart';

// ProductCategory productCategoryFromJson(String str) =>
//     ProductCategory.fromJson(json.decode(str));

// String productCategoryToJson(ProductCategory data) =>
//     json.encode(data.toJson());

// @HiveType(typeId: 0)
// class ProductCategory {
//   ProductCategory({
//     this.products,
//     this.category,
//     this.icons,
//     this.regions,
//     this.basket,
//   });

//   @HiveField(0)
//   List<Product>? products;
//   @HiveField(1)
//   List<Category>? category;
//   List<String>? icons;
//   List<String>? regions;
//   @HiveField(2)
//   List<Basket>? basket;

//   factory ProductCategory.fromJson(Map<String, dynamic> json) =>
//       ProductCategory(
//         products: json["products"] == null
//             ? null
//             : List<Product>.from(
//                 json["products"].map((x) => Product.fromJson(x))),
//         category: json["category"] == null
//             ? null
//             : List<Category>.from(
//                 json["category"].map((x) => Category.fromJson(x))),
//         icons: json["icons"] == null
//             ? null
//             : List<String>.from(json["icons"].map((x) => x)),
//         regions: json["regions"] == null
//             ? null
//             : List<String>.from(json["regions"].map((x) => x)),
//         basket: json["basket"] == null
//             ? null
//             : List<Basket>.from(json["basket"].map((x) => Basket.fromJson(x))),
//       );

//   Map<String, dynamic> toJson() => {
//         "products": products == null
//             ? null
//             : List<dynamic>.from(products!.map((x) => x.toJson())),
//         "category": category == null
//             ? null
//             : List<dynamic>.from(category!.map((x) => x.toJson())),
//         "icons":
//             icons == null ? null : List<dynamic>.from(icons!.map((x) => x)),
//         "regions":
//             regions == null ? null : List<dynamic>.from(regions!.map((x) => x)),
//         "basket": basket == null
//             ? null
//             : List<dynamic>.from(basket!.map((x) => x.toJson())),
//       };
// }

// @HiveType(typeId: 1)
// class Category {
//   Category({
//     this.name,
//     this.price,
//     this.count,
//     this.icon,
//     this.products,
//   });

//   @HiveField(3)
//   String? name;
//   @HiveField(4)
//   String? price;
//   @HiveField(5)
//   String? count;
//   @HiveField(6)
//   String? icon;
//   List<Product>? products;

//   factory Category.fromJson(Map<String, dynamic> json) => Category(
//         name: json["name"] == null ? null : json["name"],
//         price: json["price"] == null ? null : json["price"],
//         count: json["count"] == null ? null : json["count"],
//         icon: json["icon"] == null ? null : json["icon"],
//       );

//   Map<String, dynamic> toJson() => {
//         "name": name == null ? null : name,
//         "price": price == null ? null : price,
//         "count": count == null ? null : count,
//         "icon": icon == null ? null : icon,
//       };
//   getProducts(List<Product> p) {
//     this.products = p;
//   }
// }

// @HiveType(typeId: 2)
// class Product {
//   Product(
//       {this.rpid,
//       this.id,
//       this.name,
//       this.pname,
//       this.icon,
//       this.category,
//       this.description,
//       this.package,
//       this.price,
//       this.view,
//       this.gid,
//       this.region,
//       this.nutrition,
//       this.isNew = false,
//       this.isBundle = false,
//       this.bundleProductIds = const [],
//       this.baseprice = '0',
//       this.nutritionUnit = ''});

//   @HiveField(7)
//   String? rpid;
//   @HiveField(8)
//   String? id;
//   @HiveField(9)
//   String? name;
//   @HiveField(10)
//   String? pname;
//   @HiveField(11)
//   String? icon;
//   @HiveField(12)
//   String? category;
//   @HiveField(13)
//   String? description;
//   @HiveField(14)
//   String? package;
//   @HiveField(15)
//   String? price;
//   @HiveField(16)
//   String? view;
//   @HiveField(17)
//   String? gid;
//   @HiveField(18)
//   String? region;
//   @HiveField(19)
//   Nutrition? nutrition;
//   @HiveField(45, defaultValue: false)
//   bool isNew;
//   @HiveField(46, defaultValue: false)
//   bool isBundle;
//   @HiveField(47, defaultValue: [])
//   List<String> bundleProductIds;
//   @HiveField(48, defaultValue: '0')
//   String baseprice;
//   @HiveField(49, defaultValue: '')
//   String nutritionUnit;

//   factory Product.fromJson(Map<String, dynamic> json) => Product(
//       rpid: json["rpid"] == null ? null : json["rpid"],
//       id: json["id"] == null ? null : json["id"],
//       name: json["name"] == null ? null : json["name"],
//       pname: json["pname"] == null ? null : json["pname"],
//       icon: json["icon"] == null ? null : json["icon"],
//       category: json["category"] == null ? null : json["category"],
//       description: json["description"] == null ? null : json["description"],
//       package: json["package"] == null ? null : json["package"],
//       price: json["price"] == null ? null : json["price"],
//       view: json["view"] == null ? null : json["view"],
//       gid: json["gid"] == null ? null : json["gid"],
//       region: json["region"] == null ? null : json["region"],
//       nutrition: json["nutrition"] == null
//           ? null
//           : Nutrition.fromJson(json["nutrition"]),
//       isNew: json['isnew'] ?? false,
//       isBundle: json['isbundle'] ?? false,
//       bundleProductIds:
//           json['bundlepids'] != null ? getBundlePids(json['bundlepids']) : [],
//       baseprice: json['baseprice'] ?? '0',
//       nutritionUnit: json['nutritionunit'] ?? '');

//   static List<String> getBundlePids(dynamic bundlepids) {
//     var _bundlepids = bundlepids as String;
//     return _bundlepids.split(',');
//   }

//   Map<String, dynamic> toJson() => {
//         "rpid": rpid,
//         "id": id,
//         "name": name,
//         "pname": pname,
//         "icon": icon,
//         "category": category,
//         "description": description,
//         "package": package,
//         "price": price,
//         "view": view,
//         "gid": gid,
//         "region": region,
//         "nutrition": nutrition!.toJson(),
//         'isNew': isNew,
//         'isbundle': isBundle,
//         'bundlepids': bundleProductIds,
//         'baseprice': baseprice,
//         'nutritionunit': nutritionUnit,
//       };
// }

// @HiveType(typeId: 3)
// class Nutrition {
//   Nutrition({
//     this.pid,
//     this.energyValue,
//     this.protein,
//     this.carbohydrateSugar,
//     this.fat,
//     this.calcium,
//     this.cddedVitaminA,
//     this.cddedVitaminD2,
//     this.vitaminC,
//     this.sodiumNa,
//   });

//   @HiveField(20)
//   String? pid;
//   @HiveField(21)
//   String? energyValue;
//   @HiveField(22)
//   String? protein;
//   @HiveField(23)
//   String? carbohydrateSugar;
//   @HiveField(24)
//   String? fat;
//   @HiveField(25)
//   String? calcium;
//   @HiveField(26)
//   String? cddedVitaminA;
//   @HiveField(27)
//   String? cddedVitaminD2;
//   @HiveField(28)
//   String? vitaminC;
//   @HiveField(29)
//   String? sodiumNa;

//   factory Nutrition.fromJson(Map<String, dynamic> json) => Nutrition(
//         pid: json["pid"] == null ? null : json["pid"],
//         energyValue: json["energy value"] == null ? null : json["energy value"],
//         protein: json["protein"] == null ? null : json["protein"],
//         carbohydrateSugar: json["carbohydrate(sugar)"] == null
//             ? null
//             : json["carbohydrate(sugar)"],
//         fat: json["fat"] == null ? null : json["fat"],
//         calcium: json["calcium"] == null ? null : json["calcium"],
//         cddedVitaminA:
//             json["cdded vitamin a"] == null ? null : json["cdded vitamin a"],
//         cddedVitaminD2:
//             json["cdded vitamin d2"] == null ? null : json["cdded vitamin d2"],
//         vitaminC: json["vitamin c"] == null ? null : json["vitamin c"],
//         sodiumNa: json["Sodium(Na)"] == null ? null : json["Sodium(Na)"],
//       );

//   Map<String, dynamic> toJson() => {
//         "pid": pid == null ? null : pid,
//         "energy value": energyValue == null ? null : energyValue,
//         "protein": protein == null ? null : protein,
//         "carbohydrate(sugar)":
//             carbohydrateSugar == null ? null : carbohydrateSugar,
//         "fat": fat == null ? null : fat,
//         "calcium": calcium == null ? null : calcium,
//         "cdded vitamin a": cddedVitaminA == null ? null : cddedVitaminA,
//         "cdded vitamin d2": cddedVitaminD2 == null ? null : cddedVitaminD2,
//         "vitamin c": vitaminC == null ? null : vitaminC,
//         "Sodium(Na)": sodiumNa == null ? null : sodiumNa,
//       };
// }

// @HiveType(typeId: 4)
// class Basket {
//   Basket({
//     this.name,
//     this.view,
//     this.region,
//     this.icon,
//     this.items,
//   });

//   @HiveField(30)
//   String? name;
//   @HiveField(31)
//   String? view;
//   @HiveField(32)
//   String? region;
//   @HiveField(33)
//   String? icon;
//   @HiveField(34)
//   List<Item>? items;

//   factory Basket.fromJson(Map<String, dynamic> json) => Basket(
//         name: json["name"] == null ? null : json["name"],
//         view: json["view"] == null ? null : json["view"],
//         region: json["region"] == null ? null : json["region"],
//         icon: json["icon"] == null ? null : json["icon"],
//         items: json["items"] == null
//             ? null
//             : List<Item>.from(json["items"].map((x) => Item.fromJson(x))),
//       );

//   Map<String, dynamic> toJson() => {
//         "name": name == null ? null : name,
//         "view": view == null ? null : view,
//         "region": region == null ? null : region,
//         "icon": icon == null ? null : icon,
//         "items": items == null
//             ? null
//             : List<dynamic>.from(items!.map((x) => x.toJson())),
//       };
// }

// @HiveType(typeId: 5)
// class Item {
//   Item({
//     this.pid,
//     this.qty,
//     this.frequency,
//     this.sun,
//     this.mon,
//     this.tue,
//     this.wed,
//     this.thu,
//     this.fri,
//     this.sat,
//   });

//   @HiveField(35)
//   int? pid;
//   @HiveField(36)
//   int? qty;
//   @HiveField(37)
//   String? frequency;
//   @HiveField(38)
//   String? sun;
//   @HiveField(39)
//   String? mon;
//   @HiveField(40)
//   String? tue;
//   @HiveField(41)
//   String? wed;
//   @HiveField(42)
//   String? thu;
//   @HiveField(43)
//   String? fri;
//   @HiveField(44)
//   String? sat;

//   factory Item.fromJson(Map<String, dynamic> json) => Item(
//         pid: json["pid"] == null ? null : json["pid"],
//         qty: json["qty"] == null ? null : json["qty"],
//         frequency: json["frequency"] == null ? null : json["frequency"],
//         sun: json["sun"] == null ? null : json["sun"],
//         mon: json["mon"] == null ? null : json["mon"],
//         tue: json["tue"] == null ? null : json["tue"],
//         wed: json["wed"] == null ? null : json["wed"],
//         thu: json["thu"] == null ? null : json["thu"],
//         fri: json["fri"] == null ? null : json["fri"],
//         sat: json["sat"] == null ? null : json["sat"],
//       );

//   Map<String, dynamic> toJson() => {
//         "pid": pid == null ? null : pid,
//         "qty": qty == null ? null : qty,
//         "frequency": frequency == null ? null : frequency,
//         "sun": sun == null ? null : sun,
//         "mon": mon == null ? null : mon,
//         "tue": tue == null ? null : tue,
//         "wed": wed == null ? null : wed,
//         "thu": thu == null ? null : thu,
//         "fri": fri == null ? null : fri,
//         "sat": sat == null ? null : sat,
//       };
// }
