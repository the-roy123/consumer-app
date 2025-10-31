import 'dart:convert';

ConusmerOrders conusmerOrdersFromJson(String str) =>
    ConusmerOrders.fromJson(json.decode(str));

String conusmerOrdersToJson(ConusmerOrders data) => json.encode(data.toJson());

class ConusmerOrders {
  ConusmerOrders({
    this.orders,
  });

  List<Order?>? orders;

  factory ConusmerOrders.fromJson(Map<String, dynamic> json) => ConusmerOrders(
        orders: json["orders"] == null
            ? null
            : List<Order>.from(json["orders"].map((x) => Order.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "orders": orders == null
            ? null
            : List<dynamic>.from(orders!.map((x) => x!.toJson())),
      };
}

class Order {
  Order({
    this.id,
    this.amount,
    this.discount,
    this.created,
    this.updated,
    this.rating,
    this.feedback,
    this.schedule,
    this.status,
    this.remark,
    this.timestamp,
    this.type,
    this.products,
    this.rider,
    this.customer,
    this.address,
    this.transactions,
    this.delivery,
  });

  String? id;
  String? amount;
  String? discount;
  DateTime? created;
  DateTime? updated;
  String? rating;
  String? feedback;
  String? schedule;
  String? status;
  String? remark;
  DateTime? timestamp;
  String? type;
  List<OrderProduct?>? products;
  Rider? rider;
  Customer? customer;
  CustomerAddress? address;
  List<dynamic>? transactions;
  Delivery? delivery;

  factory Order.fromJson(Map<String?, dynamic> json) => Order(
        id: json["id"] == null ? null : json["id"],
        amount: json["amount"] == null ? null : json["amount"],
        discount: json["discount"] == null ? null : json["discount"],
        created:
            json["created"] == null ? null : DateTime.parse(json["created"]),
        updated:
            json["updated"] == null ? null : DateTime.parse(json["updated"]),
        rating: json["rating"] == null ? null : json["rating"],
        feedback: json["feedback"] == null ? null : json["feedback"],
        schedule: json["schedule"] == null ? null : json["schedule"],
        status: json["status"] == null ? null : json["status"],
        remark: json["remark"] == null ? null : json["remark"],
        timestamp: json["timestamp"] == null
            ? null
            : DateTime.tryParse(json["timestamp"]),
        type: json["type"] == null ? null : json["type"],
        products: json["products"] == null
            ? null
            : List<OrderProduct>.from(
                json["products"].map((x) => OrderProduct.fromJson(x))),
        rider: json["rider"] == null ? null : Rider.fromJson(json["rider"]),
        customer: json["customer"] == null
            ? null
            : Customer.fromJson(json["customer"]),
        address: json["address"] == null
            ? null
            : CustomerAddress.fromJson(json["address"]),
        transactions: json["transactions"] == null
            ? null
            : List<dynamic>.from(json["transactions"].map((x) => x)),
        delivery: json["delivery"] == null
            ? null
            : Delivery.fromJson(json["delivery"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id == null ? null : id,
        "amount": amount == null ? null : amount,
        "discount": discount == null ? null : discount,
        "created": created == null
            ? null
            : "${created?.year.toString().padLeft(4, '0')}-${created?.month.toString().padLeft(2, '0')}-${created?.day.toString().padLeft(2, '0')}",
        "updated": updated == null
            ? null
            : "${updated?.year.toString().padLeft(4, '0')}-${updated?.month.toString().padLeft(2, '0')}-${updated?.day.toString().padLeft(2, '0')}",
        "rating": rating == null ? null : rating,
        "feedback": feedback == null ? null : feedback,
        "schedule": schedule == null ? null : schedule,
        "status": status == null ? null : status,
        "remark": remark == null ? null : remark,
        "timestamp": timestamp == null ? null : timestamp!.toIso8601String(),
        "type": type == null ? null : type,
        "products": products == null
            ? null
            : List<dynamic>.from(products!.map((x) => x!.toJson())),
        "rider": rider == null ? null : rider!.toJson(),
        "customer": customer == null ? null : customer!.toJson(),
        "address": address == null ? null : address!.toJson(),
        "transactions": transactions == null
            ? null
            : List<dynamic>.from(transactions!.map((x) => x)),
        "delivery": delivery == null ? null : delivery!.toJson(),
      };
}

class CustomerAddress {
  CustomerAddress({
    this.id,
    this.label,
    this.landmark,
    this.subarea,
    this.latitude,
    this.longitude,
    this.area,
    this.region,
    this.person,
    this.cno,
  });

  String? id;
  String? label;
  String? landmark;
  String? subarea;
  String? latitude;
  String? longitude;
  String? area;
  String? region;
  String? person;
  String? cno;

  factory CustomerAddress.fromJson(Map<String, dynamic> json) =>
      CustomerAddress(
        id: json["id"] == null ? null : json["id"],
        label: json["label"] == null ? null : json["label"],
        landmark: json["landmark"] == null ? null : json["landmark"],
        subarea: json["subarea"] == null ? null : json["subarea"],
        latitude: json["latitude"] == null ? null : json["latitude"],
        longitude: json["longitude"] == null ? null : json["longitude"],
        area: json["area"] == null ? null : json["area"],
        region: json["region"] == null ? null : json["region"],
        person: json["person"] == null ? null : json["person"],
        cno: json["cno"] == null ? null : json["cno"],
      );

  Map<String, dynamic> toJson() => {
        "id": id == null ? null : id,
        "label": label == null ? null : label,
        "landmark": landmark == null ? null : landmark,
        "subarea": subarea == null ? null : subarea,
        "latitude": latitude == null ? null : latitude,
        "longitude": longitude == null ? null : longitude,
        "area": area == null ? null : area,
        "region": region == null ? null : region,
        "person": person == null ? null : person,
        "cno": cno == null ? null : cno,
      };
}

class Customer {
  Customer({
    this.id,
    this.cno,
    this.name,
  });

  String? id;
  String? cno;
  String? name;

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
        id: json["id"] == null ? null : json["id"],
        cno: json["cno"] == null ? null : json["cno"],
        name: json["name"] == null ? null : json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id == null ? null : id,
        "cno": cno == null ? null : cno,
        "name": name == null ? null : name,
      };
}

class Delivery {
  Delivery({
    this.products,
  });

  List<DeliveryProduct?>? products;

  factory Delivery.fromJson(Map<String, dynamic> json) => Delivery(
        products: json["products"] == null
            ? null
            : List<DeliveryProduct>.from(
                json["products"].map((x) => DeliveryProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "products": products == null
            ? null
            : List<dynamic>.from(products!.map((x) => x!.toJson())),
      };
}

class DeliveryProduct {
  DeliveryProduct({
    this.quantity,
    this.ddate,
    this.dtime,
    this.latitude,
    this.longitude,
    this.id,
  });

  String? quantity;
  DateTime? ddate;
  String? dtime;
  String? latitude;
  String? longitude;
  String? id;

  factory DeliveryProduct.fromJson(Map<String, dynamic> json) =>
      DeliveryProduct(
        quantity: json["quantity"] == null ? null : json["quantity"],
        ddate: json["ddate"] == null ? null : DateTime.parse(json["ddate"]),
        dtime: json["dtime"] == null ? null : json["dtime"],
        latitude: json["latitude"] == null ? null : json["latitude"],
        longitude: json["longitude"] == null ? null : json["longitude"],
        id: json["id"] == null ? null : json["id"],
      );

  Map<String, dynamic> toJson() => {
        "quantity": quantity == null ? null : quantity,
        "ddate": ddate == null
            ? null
            : "${ddate?.year.toString().padLeft(4, '0')}-${ddate?.month.toString().padLeft(2, '0')}-${ddate?.day.toString().padLeft(2, '0')}",
        "dtime": dtime == null ? null : dtime,
        "latitude": latitude == null ? null : latitude,
        "longitude": longitude == null ? null : longitude,
        "id": id == null ? null : id,
      };
}

class OrderProduct {
  OrderProduct({
    this.quantity,
    this.price,
    this.id,
  });

  String? quantity;
  String? price;
  String? id;

  factory OrderProduct.fromJson(Map<String, dynamic> json) => OrderProduct(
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

class Rider {
  Rider({
    this.id,
    this.name,
    this.cno,
  });

  String? id;
  String? name;
  String? cno;

  factory Rider.fromJson(Map<String, dynamic> json) => Rider(
      id: json["id"] == null ? null : json["id"],
      name: json["name"] == null ? null : json["name"],
      cno: json["cno"] == null ? null : json["cno"]);

  Map<String, dynamic> toJson() => {
        "id": id == null ? null : id,
        "name": name == null ? null : name,
        "cno": name == null ? null : cno,
      };
}
