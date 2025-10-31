// import 'package:dailymoo/src/infrastructure/repositories/config.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:hive/hive.dart';
// import 'package:intl/intl.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';

// import 'package:dailymoo/src/core/app_constants.dart';
// import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
// import 'package:dailymoo/src/infrastructure/models/address_model.dart';
// import 'package:dailymoo/src/infrastructure/models/basket_map.dart';
// import 'package:dailymoo/src/infrastructure/models/checkbasket.dart';
// import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
// import 'package:dailymoo/src/infrastructure/models/profile/wallet_balance.dart';
// import 'package:dailymoo/src/infrastructure/repositories/basket.dart';
// import 'package:dailymoo/src/infrastructure/repositories/profile.dart';
// import 'package:dailymoo/src/infrastructure/repositories/wallet.dart';
// import 'package:dailymoo/src/injection.dart';
// import 'package:dailymoo/src/presentation/shared/base.dart';

// class BasketCheckoutController extends BaseController {
//   final SharedPreferencesService _sharedPreferencesService =
//       getIt<SharedPreferencesService>();

//   AddressModel _address = new AddressModel(address: []);
//   AddressModel get address => _address;

//   String _addressString = "No Address";
//   String get addresString => _addressString;

//   WalletBalance _walletBalance = new WalletBalance(
//       activeGateway: [], chip: [], discounts: [], gatewayDesc: [], logo: []);
//   WalletBalance get walletBalance => _walletBalance;

//   ProductCategory _productCategory = new ProductCategory(
//     basket: [],
//     category: [],
//     icons: [],
//     products: [],
//     regions: [],
//   );
//   ProductCategory get productCategory => _productCategory;

//   String _cid = "";
//   String get cid => _cid;

//   String _balance = "";
//   String get balance => _balance;

//   Map<String, BasketMap> _basket = {};
//   Map<String, BasketMap> get basket => _basket;

//   BasketMap _selectedBasket = new BasketMap(
//     frequency: [],
//     pid: [],
//     products: [],
//     quantity: [],
//     finalMap: [],
//   );
//   BasketMap get selectedBasket => _selectedBasket;

//   Product _product = new Product();
//   Product get product => _product;

//   List<Product> _allProducts = [];
//   List<Product> get allProducts => _allProducts;

//   List<Product> _products = [];
//   List<Product> get products => _products;

//   List<Product> _notAvailableProducts = [];
//   List<Product> get notAvailableProducts => _notAvailableProducts;

//   List<String?> _pids = [];
//   List<String?> get pids => _pids;

//   List<String?> _frequencies = [];
//   List<String?> get frequencies => _frequencies;

//   List<String?> _allQty = [];
//   List<String?> get allQty => _allQty;

//   List<List<Map<String?, String?>?>?>? _queryMap = [];
//   List<List<Map<String?, String?>?>?>? get queryMap => _queryMap;

//   List<List<int>> _weekQuantity = [];
//   List<List<int>> get weekQuantity => _weekQuantity;

//   Address _selectedAddress = new Address();
//   Address get selectedAddress => _selectedAddress;

//   List<int> _prodValue = [];
//   List<int> get prodValue => _prodValue;

//   int _totalSum = 0;
//   int get totalSum => _totalSum;

//   DateTime _now = DateTime.now();

//   String _startDay = "";
//   String get startDay => _startDay;

//   List<int> _nextday = [];
//   List<int> get nextday => _nextday;

//   int _minBalance = 0;
//   int get minBalance => _minBalance;

//   Map<String, String> _getPrefilledFreq = {};
//   Map<String, String> get getPrefilledFreq => _getPrefilledFreq;

//   List<String> _weekDays = ["S", "M", "T", "W", "T", "F", "S"];
//   List<String> get weekDays => _weekDays;

//   CheckBasket _checkBasket = new CheckBasket(product: []);
//   CheckBasket get checkBasket => _checkBasket;

//   initValue() {
//     _address = new AddressModel(address: []);
//     _addressString = "No Address";
//     _walletBalance = new WalletBalance(
//         activeGateway: [], chip: [], discounts: [], gatewayDesc: [], logo: []);
//     _productCategory = new ProductCategory(
//       basket: [],
//       category: [],
//       icons: [],
//       products: [],
//       regions: [],
//     );
//     _cid = "";
//     _balance = "";
//     _basket = {};
//     _selectedBasket = new BasketMap(
//       frequency: [],
//       pid: [],
//       products: [],
//       quantity: [],
//       finalMap: [],
//     );
//     _product = new Product();
//     _allProducts = [];
//     _products = [];
//     _notAvailableProducts = [];
//     _pids = [];
//     _frequencies = [];
//     _allQty = [];
//     _queryMap = [];
//     _weekQuantity = [];
//     _selectedAddress = new Address();
//     _prodValue = [];
//     _totalSum = 0;
//     _now = DateTime.now();
//     _startDay = "";
//     _nextday = [];
//     _minBalance = 0;
//     _getPrefilledFreq = {};
//     _weekDays = ["S", "M", "T", "W", "T", "F", "S"];
//     _checkBasket = new CheckBasket(product: []);
//     notifyListeners();
//   }

//   Future<bool> checkForCuttoff() async {
//     //TODO need to fix the cuttoff time issue
//     bool _result = false;
//     String _cuttoff = (await _sharedPreferencesService
//         .getString(SpConstants.CUTOFF, defaultValue: "17:00"))!;
//     DateFormat format = DateFormat("HH:mm");
//     DateTime one = format.parse(format.format(DateTime.now()));
//     DateTime two = format.parse(_cuttoff);
//     if (two.difference(one).isNegative) {
//       _result = true;
//     } else {
//       _result = false;
//     }
//     return _result;
//   }

//   Future<void> onSkip({
//     required BuildContext context,
//     required bool isSkip,
//     required DateTime startFrom,
//     DateTime? endOn,
//     required String basketName,
//     required RoundedLoadingButtonController buttonController,
//     required Future<Widget?> minDialog(BuildContext context),
//     required Future<Widget?> warnDialog(BuildContext context),
//     required Future<Widget?> subdialog(
//         BuildContext context, String balance, String msg),
//   }) async {
//     DateFormat queryFormatter = DateFormat('yyyy-MM-dd');
//     String _accessToken = (await _sharedPreferencesService
//         .getString(SpConstants.ACCESS_TOKEN, defaultValue: ""))!;
//     Map<String, dynamic> queryParams = {
//       "access_token": "$_accessToken",
//       "adid": "${_selectedAddress.id}",
//       "pid": _pids,
//       "startdate": "${queryFormatter.format(startFrom)}",
//       "stopdate": (endOn != null) ? "${queryFormatter.format(endOn)}" : "",
//       "days": queryMap,
//       "quantity": allQty,
//       "frequency": frequencies,
//       "type": "Sub",
//       "skip": "${isSkip ? 1 : 0}"
//     };
//     await placeSub(
//       context,
//       queryParams,
//       basketName,
//       buttonController,
//       subdialog,
//       minDialog,
//       warnDialog,
//     );
//   }

//   placeSub(
//     BuildContext context,
//     Map<String, dynamic> queryParams,
//     String basketName,
//     RoundedLoadingButtonController buttonController,
//     Future<Widget?> subdialog(BuildContext context, String balance, String msg),
//     Future<Widget?> minDialog(BuildContext context),
//     Future<Widget?> warnDialog(BuildContext context),
//   ) async {
//     if (_minBalance <= int.parse(_walletBalance.balance!)) {
//       if ((_totalSum + int.parse(_walletBalance.order!)) <=
//           int.parse(_walletBalance.balance!)) {
//         if (_selectedAddress.id != null) {
//           await placeSubscription(
//             context,
//             queryParams,
//             basketName,
//             buttonController,
//             subdialog,
//           );
//         } else if (selectedAddress.id == null) {
//           showToast("Please retry");
//           buttonController.reset();
//         } else {
//           showToast("Please Select the Address");
//           buttonController.reset();
//         }
//       } else {
//         minDialog(context);
//         buttonController.reset();
//         showToast("Please recharge wallet");
//       }
//     } else {
//       buttonController.reset();
//       warnDialog(context);
//     }
//   }

//   Future<PlaceSubModel> placeSubscription(
//     BuildContext context,
//     Map<String, dynamic> queryParams,
//     String basketName,
//     RoundedLoadingButtonController buttonController,
//     Future<Widget?> subdialog(BuildContext context, String balance, String msg),
//   ) async {
//     PlaceSubModel _model = new PlaceSubModel(maps: {}, status: false);
//     try {
//       String _appVersion = (await _sharedPreferencesService
//           .getString(SpConstants.APP_VERSION, defaultValue: ""))!;
//       queryParams['v'] = _appVersion;
//       var response =
//           await BasketImplementation().placeBasket(params: queryParams);
//       response.fold(
//         (error) => print(error.message),
//         (returnMap) {
//           if (returnMap['ResponseCode'] == 200) {
//             _model.status = true;
//             _model.maps = returnMap;
//             buttonController.success();
//             subdialog(
//                 context, _walletBalance.balance!, returnMap['ResponseMsg']);
//           } else {
//             _model.status = false;
//             _model.maps = returnMap;
//             buttonController.error();
//             subdialog(
//                 context, _walletBalance.balance!, returnMap['ResponseMsg']);
//             buttonController.reset();
//           }
//         },
//       );
//     } catch (e, stacktrace) {
//       sendBugReport(error: e, stackTree: stacktrace);
//     }
//     return _model;
//   }

//   newAddress(
//     BuildContext context,
//     Future<Widget?> notAvail(BuildContext context),
//     dynamic value,
//     String cutoff,
//   ) async {
//     if (value == "Added") {
//       await getAddresses(pid: "0");
//       _selectedAddress = _address.address!.last!;
//       await getProductDetail(cutoff);
//     } else {
//       _selectedAddress = value!;
//       _allProducts = [];
//       _productCategory.products!.forEach((p) {
//         products.forEach((pro) {
//           if (p.id == pro.id &&
//               selectedAddress.region == p.region &&
//               p.view == "1") {
//             _product = p;
//             allProducts.add(_product);
//             calculateBalance(cutoff);
//           }
//         });
//         products.forEach((pro) {
//           _notAvailableProducts = [];
//           allProducts.forEach((all) {
//             if (pro.id != all.id) {
//               notAvailableProducts.add(pro);
//             }
//           });
//         });
//       });
//       if (allProducts.length != products.length) {
//         notAvail(context);
//       }
//       await getAddresses(pid: "0");
//     }
//   }

//   Future<String> getFreq(String frequency) async {
//     String selectedFreq = "";
//     try {
//       _getPrefilledFreq = {
//         "Everyday": "Everyday",
//         "Customize": "Someday",
//         "On-Interval(Every 2nd day)": "Alternate Days",
//       };
//       if (frequency.contains("On-Interval") && !frequency.contains("2nd")) {
//         selectedFreq = frequency.split("(")[1].split(")").first;
//       } else {
//         await getAddresses(pid: "0");
//       }
//     } catch (e, stacktrace) {
//       sendBugReport(error: e, stackTree: stacktrace);
//     }
//     return selectedFreq;
//   }

//   void addToBasket(index, BasketMap map) {
//     _basket[index] = map;
//     notifyListeners();
//   }

//   void removeFromBasket(index) {
//     _basket.remove(index);
//     notifyListeners();
//   }

//   setBasketData(String basketName) {
//     _selectedBasket = _basket[basketName]!;
//     _selectedBasket.finalMap!.forEach((e) {
//       List<int> _week = [];
//       e!.forEach((k) {
//         k!.values.forEach((v) {
//           _week.add(int.parse(v!));
//         });
//       });
//       _weekQuantity.add(_week);
//     });
//   }

//   getProductDetail(String cutoff) {
//     if (_address.address!.isNotEmpty) {
//       String region = "";
//       _product = Product();
//       List<Address> validAddr = [];
//       _address.address?.reversed.toList().forEach((a) {
//         region = a!.region!;
//         _allProducts = [];
//         _productCategory.products!.forEach((p) {
//           products.forEach((pro) {
//             if (p.id == pro.id && region == p.region && p.view == "1") {
//               _product = p;
//               allProducts.add(_product);
//               if ((a.subStatus ?? false) == false) {
//                 validAddr.add(a);
//                 _selectedAddress = validAddr.last;
//               }
//               a.notAvailable = false;
//               calculateBalance(cutoff);
//             }
//           });
//           products.forEach((pro) {
//             _notAvailableProducts = [];
//             allProducts.forEach((all) {
//               if (pro.id != all.id) {
//                 notAvailableProducts.add(pro);
//               }
//             });
//           });
//         });
//       });
//       // if (allProducts.length != products.length) {//TODO need to implement on ui
//       //   notAvailableDialog();
//       // }
//     }
//   }

//   calculateBalance(String cutoff) {
//     String today = "";
//     List<String>.generate(_frequencies.length, (counter) {
//       _prodValue.add(0);
//       return "";
//     });
//     for (var indx = 0; indx < _frequencies.length; indx++) {
//       String s = _frequencies[indx]!;
//       if ((s == "Customize")) {
//         List<int> w = [];
//         w = _weekQuantity[indx];
//         for (var i = 1; i <= 7; i++) {
//           DateTime date = DateTime.now();
//           String cuttoff = "";
//           cuttoff = cutoff.isEmpty ? "17:00" : cutoff;
//           DateFormat format = DateFormat("HH:mm");
//           DateTime one = format.parse(format.format(date));
//           DateTime two = format.parse(cuttoff);
//           if (two.difference(one).isNegative) {
//             date = _now.add(Duration(days: i + 1));
//             today = DateFormat('EE').format(date).toLowerCase();
//             _startDay = DateFormat('EEEE').format(date);
//           } else {
//             date = _now.add(Duration(days: i));
//             today = DateFormat('EE').format(date).toLowerCase();
//             _startDay = DateFormat('EEEE').format(date);
//           }
//           int index = (today == "sun"
//               ? 0
//               : today == "mon"
//                   ? 1
//                   : today == "tue"
//                       ? 2
//                       : today == "wed"
//                           ? 3
//                           : today == "thu"
//                               ? 4
//                               : today == "fri"
//                                   ? 5
//                                   : 6);
//           _nextday.add(w[index]);
//         }
//         _nextday.remove(0);
//         _minBalance = 0;
//         _minBalance = _nextday.first * int.parse(_products[indx].price!);
//         _prodValue[indx] = _minBalance;
//       } else {
//         _minBalance = 0;
//         _minBalance =
//             int.parse(_allQty[indx]!) * int.parse(_products[indx].price!);
//         _prodValue[indx] = _minBalance;
//       }
//     }
//     _totalSum = _prodValue.fold(0, (p, c) => p + c);
//   }

//   Future<void> getAddresses({required String pid}) async {
//     try {
//       setAppState(AppState.Busy);
//       //showLoading();
//       var _response = await ProfileImplementation().getAddress(pid: pid);
//       _response.fold(
//         (error) => debugPrint(error.message),
//         (addresses) => _address = addresses,
//       );
//       if ((_selectedAddress.addr ??
//               _selectedAddress.address ??
//               _address.address?.last!.addr ??
//               _address.address?.last!.address) !=
//           null) {
//         _addressString =
//             "${_selectedAddress.addr ?? _selectedAddress.address ?? _address.address!.last!.addr ?? _address.address!.last!.address}";
//       }
//       setAppState(AppState.Idle);
//       //closeLoading();
//     } catch (e, stacktrace) {
//       sendBugReport(error: e, stackTree: stacktrace);
//       setAppState(AppState.Idle);
//       //closeLoading();
//     }
//   }

//   Future<void> getWallet() async {
//     try {
//       setAppState(AppState.Busy);
//       showLoading();
//       var _response = await WalletImplementation().getWallet();
//       _response.fold(
//         (error) => debugPrint(error.message),
//         (walletbalance) {
//           _walletBalance = walletbalance;
//           _cid = walletbalance.cid ?? "";
//           _balance = walletbalance.balance ?? "";
//         },
//       );
//       setAppState(AppState.Idle);
//       closeLoading();
//     } catch (e, stacktrace) {
//       sendBugReport(error: e, stackTree: stacktrace);
//       setAppState(AppState.Idle);
//       closeLoading();
//     }
//   }

//   Future<void> getBasket({List<String?>? pids}) async {
//     try {
//       setAppState(AppState.Busy);
//       showLoading();
//       var _response = await BasketImplementation().getBasket(pids: pids!);
//       _response.fold(
//         (error) => showToast(error.message),
//         (basket) => _checkBasket = basket,
//       );
//       setAppState(AppState.Idle);
//       closeLoading();
//     } catch (e, stacktrace) {
//       sendBugReport(error: e, stackTree: stacktrace);
//       setAppState(AppState.Idle);
//       closeLoading();
//     }
//   }

//   Future<void> setProductCategory() async {
//     try {
//       setAppState(AppState.Busy);
//       showLoading();
//       Box box = await Hive.openBox("productCategory");
//       _productCategory = box.values.last as ProductCategory;
//       setAppState(AppState.Idle);
//       closeLoading();
//     } catch (e, stacktrace) {
//       sendBugReport(error: e, stackTree: stacktrace);
//       setAppState(AppState.Idle);
//       closeLoading();
//     }
//   }

//   Future<void> getUserAddress({
//     required String basketName,
//     required String cutoff,
//   }) async {
//     try {
//       setAppState(AppState.Busy);
//       showLoading();
//       await getAddresses(pid: "0");
//       await getWallet();
//       Box box = await Hive.openBox("productCategory");
//       _productCategory = box.values.last as ProductCategory;
//       _selectedBasket = _basket[basketName]!;
//       _pids = [];
//       _pids = _selectedBasket.pid!;
//       _weekQuantity = [];
//       _products = [];
//       _products =
//           (_selectedBasket.products!.isEmpty ? [] : _selectedBasket.products)!;
//       _frequencies = [];
//       _frequencies =
//           _selectedBasket.frequency!.isEmpty ? [] : _selectedBasket.frequency!;
//       _allQty = [];
//       _allQty =
//           _selectedBasket.quantity!.isEmpty ? [] : _selectedBasket.quantity!;
//       _queryMap = [];
//       _queryMap = _selectedBasket.finalMap;
//       _selectedBasket.finalMap!.forEach((e) {
//         List<int> week = [];
//         e!.forEach((k) {
//           k!.values.forEach((v) {
//             week.add(int.parse(v!));
//           });
//         });
//         _weekQuantity.add(week);
//       });
//       getProductDetail(cutoff);
//       setAppState(AppState.Idle);
//       closeLoading();
//     } catch (e, stacktrace) {
//       sendBugReport(error: e, stackTree: stacktrace);
//       setAppState(AppState.Idle);
//       closeLoading();
//     }
//   }
// }

// class PlaceSubModel {
//   Map<String, dynamic> maps;
//   bool status;
//   PlaceSubModel({
//     required this.maps,
//     required this.status,
//   });
// }
