// import 'package:hive/hive.dart';
// import 'package:intl/intl.dart';

// import 'package:dailymoo/src/core/app_constants.dart';
// import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
// import 'package:dailymoo/src/infrastructure/models/basket_map.dart';
// import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
// import 'package:dailymoo/src/injection.dart';
// import 'package:dailymoo/src/presentation/shared/base.dart';

// class BacketController extends BaseController {
//   final SharedPreferencesService _sharedPreferencesService =
//       getIt<SharedPreferencesService>();

//   Map<String, BasketMap> _basket = {};
//   Map<String, BasketMap> get basket => _basket;

//   DateTime _startDate = DateTime.now();
//   DateTime get startDate => _startDate;

//   DateTime _currDate = DateTime.now();
//   DateTime get currDate => _currDate;

//   DateTime _maxDate = DateTime.now().add(Duration(days: 90));
//   DateTime get maxDate => _maxDate;

//   DateTime? _endDate;
//   DateTime? get endDate => _endDate;

//   String _cuttoff = "";
//   String get cuttoff => _cuttoff;

//   String _cutoffFormat = "";
//   String get cutoffFormat => _cutoffFormat;

//   ProductCategory _productCategory = new ProductCategory(
//       basket: [], category: [], icons: [], products: [], regions: []);
//   ProductCategory get productCategory => _productCategory;

//   List<Basket> _basketList = [];
//   List<Basket> get basketList => _basketList;

//   String _region = "";
//   String get region => _region;

//   String _basketName = "";
//   String get basketName => _basketName;

//   List<Product> _productList = [];
//   List<Product> get productList => _productList;

//   List<String> _productids = [];
//   List<String> get productids => _productids;

//   List<Product> _products = [];
//   List<Product> get products => _products;

//   List<List<Map<String, String>>> _finalMap = [];
//   List<List<Map<String, String>>> get finalMap => _finalMap;

//   String _name = "";
//   String get name => _name;

//   List<String> _quantity = [];
//   List<String> get quantity => _quantity;

//   List<String> _frequency = [];
//   List<String> get frequency => _frequency;

//   List<Product> _productRepo = [];
//   List<Product> get productRepo => _productRepo;

//   BasketMap _finalBasket = BasketMap(
//       finalMap: [],
//       frequency: [],
//       name: "",
//       pid: [],
//       products: [],
//       quantity: []);
//   BasketMap get finalBasket => _finalBasket;

//   int _errorIndex = 0;
//   int get errorIndex => _errorIndex;

//   String _basketCalculated = "";
//   String get basketCalculated => _basketCalculated;

//   List<bool> _checker = [];
//   List<bool> get checker => _checker;

//   Future<String> getToken() async {
//     return (await _sharedPreferencesService.getString(SpConstants.ACCESS_TOKEN,
//         defaultValue: ""))!;
//   }

//   void addToBasket(index, BasketMap map) {
//     _basket[index] = map;
//     notifyListeners();
//   }

//   void removeFromBasket(index) {
//     _basket.remove(index);
//     notifyListeners();
//   }

//   void setInitialValues() async {
//     _basketList = [];
//     _startDate = DateTime.now();
//     _currDate = DateTime.now();
//     _maxDate = DateTime.now().add(Duration(days: 90));
//     _productCategory = new ProductCategory(
//         basket: [], category: [], icons: [], products: [], regions: []);
//     _productList = [];
//     _productids = [];
//     _products = [];
//     _finalMap = [];
//     _quantity = [];
//     _frequency = [];
//     _productRepo = [];
//     _finalBasket = BasketMap(
//         finalMap: [],
//         frequency: [],
//         name: "",
//         pid: [],
//         products: [],
//         quantity: []);
//     _checker = [];
//     // DateFormat format = DateFormat("HH:mm");
//     // DateFormat cformat = DateFormat("hh:mm a");
//     // DateTime one = format.parse(format.format(_currDate));
//     // DateTime two = format.parse(_cuttoff);
//     // _cutoffFormat = cformat.format(two);
//     // if (two.difference(one).isNegative) {
//     //   _startDate = _currDate.add(Duration(days: 2));
//     // } else {
//     //   _startDate = _currDate.add(Duration(days: 1));
//     // }
//     notifyListeners();
//   }

//   void setMinitab(Basket basket) {
//     if (basket.items!.isNotEmpty) {
//       basket.items!.forEach((i) {
//         if (_productCategory.products != null) {
//           _productCategory.products!.forEach((p) {
//             if (("${i.pid}" == p.id) && (_region == p.region)) {
//               _productRepo.add(p);
//               _productids.add("${i.pid}");
//               _quantity.add("${i.qty}");
//               _finalMap.add([
//                 {"sun": i.sun!},
//                 {"mon": i.mon!},
//                 {"tue": i.tue!},
//                 {"wed": i.wed!},
//                 {"thu": i.thu!},
//                 {"fri": i.fri!},
//                 {"sat": i.sat!}
//               ]);
//               _frequency.add(i.frequency!);
//             }
//           });
//         }
//       });
//       _productList = _productRepo;
//       _products = _productList;
//       _finalBasket = BasketMap(
//         finalMap: _finalMap,
//         frequency: _frequency,
//         name: _name,
//         pid: _productids,
//         products: _products,
//         quantity: _quantity,
//       );
//     }
//     notifyListeners();
//   }

//   void setCurrentDate() {
//     _currDate = _startDate;
//     notifyListeners();
//   }

//   void setEndDate(DateTime? value) {
//     _endDate = value;
//     notifyListeners();
//   }

//   void setStartDate(DateTime value) {
//     _startDate = value;
//     notifyListeners();
//   }

//   String onContinuePressed() {
//     String _result = "";
//     if (_basket[_basketName] == null) {
//       addToBasket(basketName, finalBasket);
//     }
//     checkZeroQuantity();
//     if (!(_checker.contains(false))) {
//       // _buttonController.reset();
//       DateFormat format = DateFormat("HH:mm");
//       DateFormat cformat = DateFormat("hh:mm a");
//       DateTime one = format.parse(format.format(_currDate));
//       DateTime two = format.parse(cuttoff);
//       _cutoffFormat = cformat.format(two);
//       if (two.difference(one).isNegative) {
//         _result = "showwarn";
//       } else {
//         _result = "notshowwarn";
//       }
//     } else {
//       showToast("The quantity should aleast be 1.");
//     }
//     return _result;
//   }

//   bool arrayContainsOtherThanZero(List<int> list) {
//     for (int i = 0; i < list.length; i++) {
//       if (list[i] > 0) {
//         return true;
//       }
//     }
//     return false;
//   }

//   void checkZeroQuantity() {
//     if (_basket.isNotEmpty && _basketName.isNotEmpty) {
//       BasketMap selectedBasket = _basket[_basketName]!;
//       _basketCalculated = _basketName;
//       List<String?> frequencies = [];
//       List<String?> allQty = [];
//       List<List<int>> weekQuantity = [];
//       selectedBasket.finalMap!.forEach((wee) {
//         List<int> week = [];
//         wee!.forEach((k) {
//           k!.values.forEach((v) {
//             week.add(int.parse(v!));
//           });
//         });
//         weekQuantity.add(week);
//       });
//       frequencies = selectedBasket.frequency!;
//       allQty = selectedBasket.quantity!;
//       int ind = 0;
//       for (int i = 0; i < allQty.length; i++) {
//         _checker.add(false);
//       }
//       products.forEach((product) {
//         ind = products.indexOf(product);
//         if (frequencies[ind] == "Customize") {
//           if (arrayContainsOtherThanZero(weekQuantity[ind])) {
//             _checker[ind] = true;
//           } else {
//             _checker[ind] = false;
//           }
//         } else if ((frequencies[ind] != "Customize")) {
//           if (int.parse(allQty[ind]!) > 0) {
//             _checker[ind] = true;
//           } else {
//             _checker[ind] = false;
//           }
//         } else {
//           _errorIndex = ind;
//         }
//       });
//     }
//   }

//   Future<DateTime> getStartdate() async {
//     var startDate = DateTime.now();
//     _cuttoff = await _sharedPreferencesService.getString(SpConstants.CUTOFF) ??
//         "17:00";
//     DateFormat format = DateFormat("HH:mm");
//     DateTime one = format.parse(format.format(startDate));
//     DateTime two = format.parse(_cuttoff);
//     if (two.difference(one).isNegative) {
//       startDate = startDate.add(Duration(days: 2));
//     } else {
//       startDate = startDate.add(Duration(days: 1));
//     }
//     return startDate;
//   }

//   Future<int> getDataFromHive() async {
//     int _result = 0;
//     try {
//       showLoading();
//       setAppState(AppState.Busy);
//       _region = (await _sharedPreferencesService.getString(SpConstants.ADDRESS,
//           defaultValue: ""))!;
//       Box b = await Hive.openBox("productCategory");
//       _productCategory = b.values.last as ProductCategory;
//       if (_productCategory.basket != null) {
//         _productCategory.basket!.forEach((b) {
//           if (b.region == _region) {
//             _basketList.add(b);
//           }
//         });
//         _basketList.toSet().toList();
//         _basketName = _basketList[0].name!;
//         _result = _basketList.length;
//       }
//       setAppState(AppState.Idle);
//       closeLoading();
//     } catch (e, stacktrace) {
//       sendBugReport(error: e, stackTree: stacktrace);
//       setAppState(AppState.Idle);
//       //closeLoading();
//     }
//     return _result;
//   }
// }
