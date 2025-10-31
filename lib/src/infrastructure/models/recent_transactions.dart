import 'dart:convert';

RecentTransaction recentTransactionFromJson(String str) =>
    RecentTransaction.fromJson(json.decode(str));

String recentTransactionToJson(RecentTransaction data) =>
    json.encode(data.toJson());

class RecentTransaction {
  RecentTransaction({
    this.transaction,
  });

  List<Transaction?>? transaction;

  factory RecentTransaction.fromJson(Map<String, dynamic> json) =>
      RecentTransaction(
        transaction: json["transaction"] == null
            ? null
            : List<Transaction>.from(
                json["transaction"].map((x) => Transaction.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "transaction": transaction == null
            ? null
            : List<dynamic>.from(transaction!.map((x) => x!.toJson())),
      };
}

class Transaction {
  Transaction({
    this.id,
    this.cid,
    this.ttype,
    this.description,
    this.treason,
    this.tsource,
    this.staff,
    this.tdate,
    this.ttime,
    this.amount,
    this.ledger,
    this.products,
  });

  String? id;
  String? cid;
  Ttype? ttype;
  String? description;
  String? treason;
  Tsource? tsource;
  String? staff;
  String? tdate;
  String? ttime;
  String? amount;
  String? ledger;
  List<TransactionProduct?>? products;

  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
        id: json["id"] == null ? null : json["id"],
        cid: json["cid"] == null ? null : json["cid"],
        ttype: json["ttype"] == null ? null : ttypeValues.map[json["ttype"]],
        description: json["description"] == null ? null : json["description"],
        treason: json["treason"] == null ? null : json["treason"],
        tsource:
            json["tsource"] == null ? null : tsourceValues.map[json["tsource"]],
        staff: json["staff"] == null ? null : json["staff"],
        tdate: json["tdate"] == null ? null : json["tdate"],
        ttime: json["ttime"] == null ? null : json["ttime"],
        amount: json["amount"] == null ? null : json["amount"],
        ledger: json["ledger"] == null ? null : json["ledger"],
        products: json["products"] == null
            ? null
            : List<TransactionProduct>.from(
                json["products"].map((x) => TransactionProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id == null ? null : id,
        "cid": cid == null ? null : cid,
        "ttype": ttype == null ? null : ttypeValues.reverse[ttype],
        "description": description == null ? null : description,
        "treason": treason == null ? null : treason,
        "tsource": tsource == null ? null : tsourceValues.reverse[tsource],
        "staff": staff == null ? null : staff,
        "tdate": tdate == null ? null : tdate,
        "ttime": ttime == null ? null : ttime,
        "amount": amount == null ? null : amount,
        "ledger": ledger == null ? null : ledger,
        "products": products == null
            ? null
            : List<dynamic>.from(products!.map((x) => x!.toJson())),
      };
}

class TransactionProduct {
  TransactionProduct({
    this.quantity,
    this.price,
    this.id,
  });

  String? quantity;
  String? price;
  String? id;

  factory TransactionProduct.fromJson(Map<String, dynamic> json) =>
      TransactionProduct(
        quantity: json["quantity"] == null ? null : json["quantity"],
        price: json["price"] == null ? null : json["price"],
        id: json["id"] == null ? null : json["id"],
      );

  Map<String, dynamic> toJson() => {
        "quantity": quantity == null ? null : quantity,
        "price": price == null ? null : price,
        "id": id == null ? null : id,
      };
}

// enum Treason {
//   AUTO_ORDER,
//   AUTO_GENERATED,
//   MANUAL_ORDER_EXECUTED,
//   VIA_PAYMENT_GATEWAY,
//   PG,
//   CASHBACK
// }

// final treasonValues = EnumValues({
//   "Auto Generated": Treason.AUTO_GENERATED,
//   "Auto Order": Treason.AUTO_ORDER,
//   "Manual Order Executed": Treason.MANUAL_ORDER_EXECUTED,
//   "PG": Treason.PG,
//   "Via Payment Gateway": Treason.VIA_PAYMENT_GATEWAY,
//   "Scratch card": Treason.CASHBACK,
// });

enum Tsource { SERVER, BACKEND, ONLINE }

final tsourceValues = EnumValues({
  "Backend": Tsource.BACKEND,
  "Online": Tsource.ONLINE,
  "Server": Tsource.SERVER
});

enum Ttype { DEBIT, CREDIT }

final ttypeValues = EnumValues({"Credit": Ttype.CREDIT, "Debit": Ttype.DEBIT});

class EnumValues<T> {
  Map<String?, T> map;
  late Map<T, String?> reverseMap;

  EnumValues(this.map);

  Map<T, String?> get reverse {
    reverseMap = map.map((k, v) => new MapEntry(v, k));

    return reverseMap;
  }
}
