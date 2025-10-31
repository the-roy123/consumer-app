import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/offers.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/infrastructure/models/weekly_subscription.dart';
import 'package:dailymoo/src/infrastructure/repositories/offer.dart';
import 'package:dailymoo/src/infrastructure/repositories/order.dart';
import 'package:dailymoo/src/infrastructure/repositories/product.dart';
import 'package:dailymoo/src/infrastructure/repositories/subscription.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/features/selectcity/ui/select_city.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';

class HomeController extends BaseController {
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();

  String _name = "";
  String get name => _name;
  int? _productId;
  int? get productId => _productId;
  String? _customerNumber;
  String? get customerNumber => _customerNumber;
  // int? productId;
  // int? customerNumber;
  List<String> _weekDays = [
    "Sunday",
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday"
  ];
  List<String> get weekDays => _weekDays;

  List<String> _days = ["sun", "mon", "tue", "wed", "thu", "fri", "sat"];
  List<String> get days => _days;

  // List<String> _cities = ["Bhubaneswar", "Cuttack", "Rourkela", "Kolkata"];

  String _address = "";
  String get address => _address;

  SubscriptionWeekly _weeklyOrders = new SubscriptionWeekly(count: 0);
  SubscriptionWeekly get weeklyOrders => _weeklyOrders;

  Map<int, List<WeekDay?>> _subscriptionMap = {};
  Map<int, List<WeekDay?>> get subscriptionMap => _subscriptionMap;

  List<DateTime> _dates = [];
  List<DateTime> get dates => _dates;

  List<Category> _category = [];
  List<Category> get category => _category;

  Map<String, Product> _productMap = {};
  Map<String, Product> get productMap => _productMap;

  Offers _offers = new Offers(offers: []);
  Offers get offers => _offers;

  List<Offer> _namedOffer = [];
  List<Offer> get namedOffer => _namedOffer;

  bool _hasAccessToken = true;
  bool get hasAccessToken => _hasAccessToken;

  DateFormat _formatter = DateFormat('EE');

  late ProductCategory localCategory;

  initValue() {
    _name = "";
    _productId;
    _customerNumber;
    _weekDays = [
      "Sunday",
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday"
    ];
    _days = ["sun", "mon", "tue", "wed", "thu", "fri", "sat"];
    // _cities = ["Bhubaneswar", "Cuttack", "Rourkela", "Kolkata"];
    _address = "";
    _weeklyOrders = new SubscriptionWeekly(count: 0);
    _subscriptionMap = {};
    _dates = [];
    _category = [];
    _productMap = {};
    _namedOffer = [];
    _hasAccessToken = true;
    notifyListeners();
  }

  Future<bool> updateWeeklySubs({
    // required RoundedLoadingButtonController btnController,
    required BuildContext context,
    required String pid,
    required String quantity,
    required String day,
    required String frequency,
    required String sid,
  }) async {
    var _result = false;
    final String _accessToken =
        await _sharedPreferencesService.getString(SpConstants.ACCESS_TOKEN) ??
            '';
    final String _version =
        await _sharedPreferencesService.getString(SpConstants.APP_VERSION) ??
            '';
    var queryParams = {
      'access_token': _accessToken,
      'pid': pid,
      'quantity': quantity,
      'day': day,
      'sid': sid,
      'frequency': frequency,
      'v': _version,
    };
    Either<ApiError, Map<String, dynamic>> _response =
        await SubscriptionImplementation()
            .updateWeeklySubs(queryParams: queryParams);
    _response.fold((error) => print(error.message), (resMap) async {
      if (resMap['ResponseCode'] == 200) {
        // btnController.success();
        await getWeeklyOrders(context);
        // final SubscriptionWeekly _weeklySubs =
        //     SubscriptionWeekly.fromJson(json.decode(resMap["response"]));

        _result = true;
      } else {
        // btnController.error();
        _result = false;
      }
    });
    return _result;
  }

  Future callProducts() async {
    try {
      showLoading();
      setAppState(AppState.Busy);
      _name = (await _sharedPreferencesService.getString(SpConstants.NAME,
          defaultValue: "Guest"))!;
      _address =
          (await _sharedPreferencesService.getString(SpConstants.ADDRESS)) ??
              '';
      var accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
      if (accessToken!.isNotEmpty) {
        _hasAccessToken = true;
      } else {
        _hasAccessToken = false;
      }
      Either<ApiError, ProductCategory> _productResponse =
          await ProductImplementation().getLocalProducts();
      _productResponse.fold(
        (error) => debugPrint(error.message),
        (data) {
          localCategory = data;
          _category = [];
          data.category!.forEach((cate) {
            cate.products = [];
            data.products!.forEach((product) {
              if (product.category == cate.name &&
                  product.view == "1" &&
                  _address == product.region) {
                cate.products!.add(product);
              }
            });
            if (cate.products!.length >= 1) {
              _category.add(cate);
            }
          });
          if (_category.isEmpty) {
            Get.offAll(SelectCityScreen(
              isQuickLogin: false,
            ));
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
    notifyListeners();
  }

  Future<void> getOffers() async {
    try {
      Either<ApiError, Offers> _offerResponse =
          await OfferImplementation().getOffers();
      String? _accessToken = await _sharedPreferencesService
          .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
      String? _region =
          await _sharedPreferencesService.getString(SpConstants.ADDRESS);
      String? _regionid =
          await _sharedPreferencesService.getString(SpConstants.ADDRESS_ID);
      print('RegionId is ${_regionid} ${_region}');
      if (_accessToken.toString().isEmpty) {
        CheckOffers(_regionid, _offerResponse);
      }
      if (_accessToken.toString().isNotEmpty) {
        _offerResponse.fold(
          (error) => debugPrint(error.message),
          (offers) {
            _offers = offers;
            offers.offers!.forEach((e) {
              if (e!.type!.contains("home")) {
                _namedOffer.add(e);
              }
            });
          },
        );
      }
      notifyListeners();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
    }
  }

  void CheckOffers(String? regionId, Either<ApiError, Offers> offerResponse) {
    _namedOffer.clear();
    if (regionId == null) {
      debugPrint("Region ID is null");
      return;
    }
    offerResponse.fold(
      (error) => debugPrint(error.message),
      (offers) {
        _offers = offers;
        for (var e in offers.offers ?? []) {
          if (e == null || e.visiblegids == null) continue;
          final gids = e.visiblegids!.split(',').map((g) => g.trim()).toSet();
          if (gids.contains(regionId)) {
            _namedOffer.add(e);
          }
        }
      },
    );
  }

  Future<void> deleteVacation(BuildContext context) async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      Either<ApiError, bool> _currentSubResponse =
          await OrderImplementation().deleteVacation();
      _currentSubResponse.fold(
        (error) => showToast(error.message),
        (status) {
          getWeeklyOrders(context);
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

  Future<void> getWeeklyOrders(BuildContext context) async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      _weeklyOrders = SubscriptionWeekly();
      if (_hasAccessToken) {
        Either<ApiError, SubscriptionWeekly> _orderResponse =
            await OrderImplementation()
                .getWeeklySubScription(context, limit: '');
        _orderResponse.fold(
          (error) => debugPrint(error.message),
          (orders) async {
            _weeklyOrders = orders;
            if (_weeklyOrders.count != 0 && _hasAccessToken) {
              DateTime todayDate = DateTime.now().add(Duration(days: 1));
              String? cuttoff = await _sharedPreferencesService
                  .getString(SpConstants.CUTOFF, defaultValue: "");
              DateFormat format = DateFormat("HH:mm");
              DateTime one = format.parse(format.format(todayDate));
              DateTime two = format.parse(cuttoff!);
              if (two.difference(one).isNegative) {
                todayDate = todayDate.add(Duration(days: 1));
              }
              for (int i = 0; i < 7; i++) {
                switch (_formatter.format(todayDate.add(Duration(days: i)))) {
                  case "Sun":
                    _subscriptionMap[i] = _weeklyOrders.subscriptions!.sun!;
                    _dates.add(_weeklyOrders.week!.sun!);
                    break;
                  case "Mon":
                    _subscriptionMap[i] = _weeklyOrders.subscriptions!.mon!;
                    _dates.add(_weeklyOrders.week!.mon!);
                    break;
                  case "Tue":
                    _subscriptionMap[i] = _weeklyOrders.subscriptions!.tue!;
                    _dates.add(_weeklyOrders.week!.tue!);
                    break;
                  case "Wed":
                    _subscriptionMap[i] = _weeklyOrders.subscriptions!.wed!;
                    _dates.add(_weeklyOrders.week!.wed!);
                    break;
                  case "Thu":
                    _subscriptionMap[i] = _weeklyOrders.subscriptions!.thu!;
                    _dates.add(_weeklyOrders.week!.thu!);
                    break;
                  case "Fri":
                    _subscriptionMap[i] = _weeklyOrders.subscriptions!.fri!;
                    _dates.add(_weeklyOrders.week!.fri!);
                    break;
                  case "Sat":
                    _subscriptionMap[i] = _weeklyOrders.subscriptions!.sat!;
                    _dates.add(_weeklyOrders.week!.sat!);
                    break;
                }
              }
            } else {
              _weeklyOrders = SubscriptionWeekly();
            }

            _productMap = {};
            localCategory.products!.forEach((product) {
              _subscriptionMap.values.toList().forEach((va) {
                va.forEach((w) {
                  if (product.id == w!.id) {
                    _productMap[product.id!] = product;
                  }
                });
              });
            });
          },
        );
      } else {
        _weeklyOrders = SubscriptionWeekly(count: 0);
      }
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }

  Future<void> reloadInitialData() async {
    try {
      await ProductImplementation().getProductList();
      callProducts();
      getOffers();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }
}
