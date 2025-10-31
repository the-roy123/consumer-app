import 'package:dailymoo/src/infrastructure/repositories/product.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/customer_order.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/infrastructure/repositories/order.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';

class RecentSubscriptionController extends BaseController {
  ProductCategory _productCategory = new ProductCategory();
  ProductCategory get productCategory => _productCategory;

  ConusmerOrders _conusmerOrders = new ConusmerOrders(orders: []);
  ConusmerOrders get conusmerOrders => _conusmerOrders;

  int _count = 0;
  int get count => _count;

  bool _isEmpty = false;
  bool get isEmpty => _isEmpty;

  initValue() {
    _count = 0;
    _isEmpty = false;
    _productCategory = new ProductCategory();
    _conusmerOrders = new ConusmerOrders(orders: []);
    notifyListeners();
  }

  resetValue() {
    _conusmerOrders.orders!.clear();
    notifyListeners();
  }

  updateCounter() {
    _count++;
    getOrders();
  }

  Future<void> getOrders() async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      Either<ApiError, ConusmerOrders> _response =
          await OrderImplementation().getOrders(limit: "$_count");
      _response.fold(
        (error) => debugPrint(error.message),
        (orders) {
          if (orders.orders!.isNotEmpty) {
            if (_conusmerOrders.orders!.isNotEmpty) {
              _conusmerOrders.orders!.addAll(orders.orders!);
            } else {
              _conusmerOrders = orders;
            }
          } else {
            _isEmpty = true;
          }
        },
      );
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }

  Future<void> getHiveProduct() async {
    try {
      setAppState(AppState.Busy);
      //showLoading();
      var _productResponse = await ProductImplementation().getLocalProducts();
      _productResponse.fold((error) => print(error.message),
          (product) => _productCategory = product);
      // Box box = await Hive.openBox("productCategory");
      // _productCategory = box.values.last as ProductCategory;
      setAppState(AppState.Idle);
      //closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      //closeLoading();
    }
  }
}
