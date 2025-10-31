import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/infrastructure/models/product/recommend.dart';
import 'package:dailymoo/src/infrastructure/repositories/product.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

class ProductRecommendController extends BaseController {
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();
  DateTime _doj = DateTime.now();

  int _days = 0;
  int get days => _days;

  RecommendModel _recommendModel = new RecommendModel(product: []);
  RecommendModel get recommendModel => _recommendModel;

  List<Product> _products = [];
  List<Product> get products => _products;

  bool neverShow = false;
  bool alreadyReviewd = false;
  String laterDate = "";
  int laterDiff = 0;

  DateFormat format = DateFormat('yyyy-MM-dd');

  initValue() {
    _days = 0;
    _recommendModel = new RecommendModel(product: []);
    _products = [];
    neverShow = false;
    alreadyReviewd = false;
    laterDate = "";
    laterDiff = 0;
    notifyListeners();
  }

  setNeverShowValue(bool value) async {
    await _sharedPreferencesService.setBool(SpConstants.NEVERSHOW, value);
  }

  setReviewValue(bool value) async {
    await _sharedPreferencesService.setBool(SpConstants.REVIEWED, value);
  }

  setLaterDate(String date) async {
    await _sharedPreferencesService.setString(SpConstants.LATERDATE, date);
  }

  Future<bool> getPreferenceData({required String doj}) async {
    bool _result = false;
    try {
      setAppState(AppState.Busy);
      showLoading();
      if (doj.isNotEmpty) {
        _doj = DateTime.parse(doj);
      } else {
        _doj = DateTime.now();
      }
      _days = DateTime.now().difference(_doj).inDays;
      neverShow = (await _sharedPreferencesService
          .getBool(SpConstants.NEVERSHOW, defaultValue: false))!;
      alreadyReviewd = (await _sharedPreferencesService
          .getBool(SpConstants.REVIEWED, defaultValue: false))!;
      laterDate = (await _sharedPreferencesService
          .getString(SpConstants.LATERDATE, defaultValue: ""))!;
      DateTime d;
      if (laterDate.isNotEmpty) {
        d = DateTime.parse(laterDate);
      } else {
        d = DateTime.now();
      }
      laterDiff = DateTime.now().difference(d).inDays;
      if (days >= 7) {
        if (laterDiff >= 2 && neverShow != true && alreadyReviewd != true) {
          Future.delayed(Duration(seconds: 2), () async {
            await _sharedPreferencesService.setString(
                SpConstants.LATERDATE, format.format(DateTime.now()));
            _result = true;
          });
        }
      }
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
    return _result;
  }

  Future<void> getHiveData() async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      late ProductCategory v;
      String reg = (await _sharedPreferencesService
          .getString(SpConstants.ADDRESS, defaultValue: ""))!;
      // Box b = await Hive.openBox("productCategory");
      // ProductCategory v = b.values.last as ProductCategory;
      var _productResponse = await ProductImplementation().getLocalProducts();
      _productResponse.fold(
          (error) => print(error.message), (product) => v = product);
      Either<ApiError, RecommendModel> _response =
          await ProductImplementation().productRecommendtion();
      _response.fold(
        (error) => debugPrint(error.message),
        (model) {
          _recommendModel = model;
          model.product!.forEach((r) {
            v.products!.forEach((p) {
              if (p.id == r && p.region == reg) {
                _products.add(p);
              }
            });
          });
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
}
