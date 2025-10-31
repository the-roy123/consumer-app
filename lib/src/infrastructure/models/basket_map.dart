import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';

class BasketMap {
  BasketMap({
    this.pid,
    this.products,
    this.finalMap,
    this.name,
    this.quantity,
    this.frequency,
  });

  List<String?>? pid;
  List<Product>? products;
  List<List<Map<String?, String?>?>?>? finalMap;
  String? name;
  List<String?>? quantity;
  List<String?>? frequency;
}
