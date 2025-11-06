import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/app_events.dart';
import 'package:dailymoo/src/core/appeventhandler.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/address_model.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/infrastructure/models/profile/wallet_balance.dart';
import 'package:dailymoo/src/infrastructure/repositories/product.dart';
import 'package:dailymoo/src/infrastructure/repositories/profile.dart';
import 'package:dailymoo/src/infrastructure/repositories/subscription.dart';
import 'package:dailymoo/src/infrastructure/repositories/wallet.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/features/productrecommend/ui/product_recommend.dart';
import 'package:dailymoo/src/presentation/features/vacation/controller/vacation.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:velocity_x/velocity_x.dart';

class NewCheckoutController extends BaseController {
  final SharedPreferencesService _preferencesService =
      getIt<SharedPreferencesService>();

  AddressModel _address = new AddressModel(address: []);
  AddressModel get address => _address;

  WalletBalance _walletBalance = new WalletBalance();
  WalletBalance get walletBalance => _walletBalance;

  ProductCategory _productCategory = new ProductCategory(
    category: [],
    icons: [],
    products: [],
    regions: [],
  );
  ProductCategory get productCategory => _productCategory;

  String _cid = "";
  String get cid => _cid;

  String _balance = "";
  String get balance => _balance;

  Address? _selectedAddress = new Address();
  Address? get selectedAddress => _selectedAddress;

  Product _prod = new Product();
  Product get prod => _prod;

  DateTime _now = DateTime.now();
  DateTime get now => _now;

  String _startDay = "";
  String get startDay => _startDay;

  List<int> _nextday = [];
  List<int> get nextday => _nextday;

  int _minBalance = 0;
  int get minBalance => _minBalance;

  List<String> _weekDays = ["S", "M", "T", "W", "T", "F", "S"];
  List<String> get weekDays => _weekDays;

  int? _productId;
  int? get productId => _productId;
  initValue() {
    _address = new AddressModel(address: []);
    _walletBalance = new WalletBalance();
    _productCategory = new ProductCategory(
      category: [],
      icons: [],
      products: [],
      regions: [],
    );
    _cid = "";
    _balance = "";
    _productId;
    _selectedAddress = new Address();
    _prod = new Product();
    _now = DateTime.now();
    _startDay = "";
    _nextday = [];
    _minBalance = 0;
    _weekDays = ["S", "M", "T", "W", "T", "F", "S"];
    notifyListeners();
  }

  String getFreq(String frequency) {
    String selectedFreq = "";
    try {
      Map<String, String> _getPrefilledFreq = {
        "Everyday": "Everyday",
        "Customize": "Someday",
        "On-Interval(Every 2nd day)": "Alternate Days",
        "One-Time": "One Day",
      };

      if (frequency.contains("On-Interval") && !frequency.contains("2nd")) {
        selectedFreq = frequency.split("(")[1].split(")").first;
      } else {
        selectedFreq = _getPrefilledFreq[frequency]!;
      }
    } catch (e) {
      print(e);
    }

    return selectedFreq;
  }

  Future<void> getLocalProducts() async {
    try {
      var _response = await ProductImplementation().getLocalProducts();
      _response.fold((error) => showToast(error.message), (productCategory) {
        _productCategory = productCategory;
      });
    } catch (e, stackTrace) {
      sendBugReport(error: e, stacktrace: stackTrace);
    }
  }

  Future<void> newAddress({
    required dynamic value,
    required String pid,
    required String? adid,
    required List<Map<String, String>> finalMap,
    required bool isModifying,
    required Map<String, dynamic> subMap,
    required String cutoff,
    required Function notAvailableDialog,
    required Function modifyDialog,
    required Product product,
  }) async {
    try {
      setAppState(AppState.Busy);
      if (value == "Added") {
        await getAddress(pid: pid);
        _selectedAddress = _address.address!.last!;
        await getProductDetails(
          adid: adid,
          modifyDialog: modifyDialog,
          cutoff: cutoff,
          isModifying: isModifying,
          finalMap: finalMap,
          notAvailableDialog: notAvailableDialog,
          subMap: subMap,
          product: product,
        );
      } else {
        _selectedAddress = value;
        await getProductDetails(
          adid: adid,
          modifyDialog: modifyDialog,
          cutoff: cutoff,
          isModifying: isModifying,
          finalMap: finalMap,
          notAvailableDialog: notAvailableDialog,
          subMap: subMap,
          product: product,
        );
        await getAddress(pid: pid);
      }
      setAppState(AppState.Idle);
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
    }
  }

  calculateBalance({
    required List<Map<String, String>> finalMap,
    required bool isModifying,
    required Map<String, dynamic> subMap,
    required String cutoff,
    required Product product,
  }) {
    String today = "";
    if ((subMap["frequency"] == "Customize")) {
      for (var i = 1; i <= 7; i++) {
        DateTime date = DateTime.now();
        String cuttoff = "";
        cuttoff = cutoff.isEmpty ? "17:00" : cutoff;
        DateFormat format = DateFormat("HH:mm");
        DateTime one = format.parse(format.format(date));
        DateTime two = format.parse(cuttoff);
        if (two.difference(one).isNegative) {
          date = _now.add(Duration(days: i + 1));
          today = DateFormat('EE').format(date).toLowerCase();
          _startDay = DateFormat('EEEE').format(date);
        } else {
          date = now.add(Duration(days: i));
          today = DateFormat('EE').format(date).toLowerCase();
          _startDay = DateFormat('EEEE').format(date);
        }
        int index = (today == "sun"
            ? 0
            : today == "mon"
            ? 1
            : today == "tue"
            ? 2
            : today == "wed"
            ? 3
            : today == "thu"
            ? 4
            : today == "fri"
            ? 5
            : 6);
        _nextday.add(int.parse(finalMap[index][today]!));
        _minBalance = nextday.first * int.parse(product.price!);
      }
    } else {
      _minBalance =
          int.parse(subMap["quantity"]) *
          int.parse(product.price == null ? "0" : product.price!);
    }
  }

  Future<void> getProductDetails({
    required String? adid,
    required List<Map<String, String>> finalMap,
    required bool isModifying,
    required Map<String, dynamic> subMap,
    required String cutoff,
    required Function notAvailableDialog,
    required Function modifyDialog,
    required Product product,
  }) async {
    try {
      if (_address.address!.isNotEmpty) {
        String? region = "";
        _prod = new Product();
        List<Address?> validAddr = [];
        if (_selectedAddress?.addr != null) {
          region = selectedAddress?.region;
          if (_productCategory.products != null) {
            _productCategory.products!.forEach((p) {
              if (p.id == product.id && region == p.region && p.view == "1") {
                _prod = p;
                product = _prod;
                if (adid == null &&
                    (selectedAddress?.subStatus ?? false) == false) {
                  selectedAddress?.notAvailable = false;
                  validAddr.add(selectedAddress);
                }
                calculateBalance(
                  finalMap: finalMap,
                  isModifying: isModifying,
                  subMap: subMap,
                  cutoff: cutoff,
                  product: product,
                );
              }
            });
          }
        } else {
          _address.address?.reversed.toList().forEach((a) {
            region = a!.region!;
            _productCategory.products!.forEach((p) {
              if (p.id == product.id && region == p.region && p.view == "1") {
                _prod = p;
                // product = _prod;
                if (adid == null && (a.subStatus ?? false) == false) {
                  a.notAvailable = false;
                  validAddr.add(a);
                  _selectedAddress = validAddr.last;
                }
                calculateBalance(
                  finalMap: finalMap,
                  isModifying: isModifying,
                  subMap: subMap,
                  cutoff: cutoff,
                  product: product,
                );
              }
            });
          });
        }
        if (_prod.category.isEmptyOrNull) {
          notAvailableDialog();
        }
        if (selectedAddress!.address!.isEmpty && _address.address!.isNotEmpty) {
          modifyDialog();
        }
      }
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
    }
  }

  Future<void> getUserInfo({
    required String pid,
    required String? adid,
    required List<Map<String, String>> finalMap,
    required bool isModifying,
    required Map<String, dynamic> subMap,
    required String cutoff,
    required Function notAvailableDialog,
    required Function modifyDialog,
    required Product product,
  }) async {
    try {
      setAppState(AppState.Busy);
      await getAddress(pid: pid);
      await getWalletBalance();
      _cid = _walletBalance.cid == null ? "" : _walletBalance.cid!;
      _balance = _walletBalance.balance!;
      if (_address.address != null) {
        _address.address!.forEach((element) {
          if (element!.id == adid) {
            _selectedAddress = element;
          }
        });
        if (_selectedAddress!.address == null) {
          String _selectedRegion = (await _preferencesService.getString(
            SpConstants.ADDRESS,
            defaultValue: "",
          ))!;
          var address = _address.address!
              .where((e) => e!.region == _selectedRegion)
              .toList();
          if (address.isNotEmpty) _selectedAddress = address.first;
        }
      }
      getProductDetails(
        adid: adid,
        finalMap: finalMap,
        isModifying: isModifying,
        subMap: subMap,
        cutoff: cutoff,
        notAvailableDialog: notAvailableDialog,
        modifyDialog: modifyDialog,
        product: product,
      );
      setAppState(AppState.Idle);
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
    }
  }

  Future<void> getAddress({required String pid}) async {
    try {
      var _response = await ProfileImplementation().getAddress(
        pid: productId.toString(),
      );
      _response.fold(
        (error) => debugPrint(error.message),
        (model) => _address = model,
      );
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
    }
  }

  Future<void> getWalletBalance() async {
    try {
      var response = await WalletImplementation().getWallet();
      response.fold(
        (error) => showToast(error.message),
        (balance) => _walletBalance = balance,
      );
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
    }
  }

  Future<void> reloadBalance() async {
    try {
      setAppState(AppState.Busy);
      var response = await WalletImplementation().getWallet();
      response.fold(
        (error) => showToast(error.message),
        (balance) => _walletBalance = balance,
      );
      setAppState(AppState.Idle);
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
    }
  }

  reload() => notifyListeners();

  Future<bool> onSmallButtonPressed(Product product) async {
    bool _result = false;
    try {
      // Vacation check
      // checkVacationDate

      final vacationController = Get.context != null
          ? Provider.of<VacationController>(Get.context!, listen: false)
          : null;
      if (vacationController != null) {
        final vacationFrom = vacationController.vacationfrom;
        final vacationTo = vacationController.vacationto;
        print('@@@@@ ${vacationFrom} ${vacationTo}');
        if (vacationFrom.year != 0 && vacationTo.year != 0) {
          // Block if today is within vacation period
          final today = DateTime.now();
          if (!(today.isBefore(vacationFrom) || today.isAfter(vacationTo))) {
            showToast(
              "You cannot place a subscription during your vacation period.",
            );
            return false;
          }
        }
      }
      String _selectedRegion = (await _preferencesService.getString(
        SpConstants.ADDRESS,
        defaultValue: "",
      ))!;
      var adid = _selectedAddress == null
          ? ""
          : _selectedAddress?.id == null
          ? ""
          : _selectedAddress?.id;
      var bid = _selectedAddress == null
          ? "0"
          : _selectedAddress?.bid == null
          ? "0"
          : _selectedAddress?.bid;
      if (!product.id.isEmptyOrNull) {
        if (adid!.isNotEmpty && bid != "0") {
          if (_selectedRegion != _selectedAddress!.region) {
            showToast("Please Change Address");
          } else {
            _result = true;
          }
        } else {
          showToast(
            (bid == "0")
                ? "Address is not servicable"
                : "Please Select the Address",
          );
          _result = false;
        }
      } else {
        showToast("Product not available in your region");
        _result = false;
      }
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
    }
    return _result;
  }

  Future<void> modifySub({
    required BuildContext context,
    required Product product,
    required Map<String, dynamic> subMap,
    required RoundedLoadingButtonController buttonController,
    required Function warnDialog,
    required Function minOrderDialog,
    required String startFrom,
    required Future<Widget?> subDialog(String balance, String message),
  }) async {
    try {
      setAppState(AppState.Busy);
      if ((minBalance + int.parse(_walletBalance.order!)) <=
          int.parse(_walletBalance.balance!)) {
        if (minBalance <= int.parse(_walletBalance.balance!)) {
          subMap['adid'] = _selectedAddress?.id;
          buttonController.start();
          if (subMap['adid'] != null && subMap['adid'] != '') {
            modifySubscription(
              context: context,
              product: product,
              startFrom: startFrom,
              buttonController: buttonController,
              queryParams: subMap,
              subDialog: subDialog,
            ).then((value) => buttonController.reset());
          } else {
            showToast("Please Select the Address");
            buttonController.reset();
          }
        } else {
          warnDialog();
          buttonController.reset();
          showToast("Please add Balance");
        }
      } else {
        buttonController.reset();
        minOrderDialog();
      }
      setAppState(AppState.Idle);
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
    }
  }

  Future<void> placeSub({
    required BuildContext context,
    required Map<String, dynamic> subMap,
    required Product product,
    required RoundedLoadingButtonController buttonController,
    required Function warnDialog,
    required Function minOrderDialog,
    required Future<Widget?> subDialog(String balance, String message),
    required String startFrom,
  }) async {
    try {
      setAppState(AppState.Busy);
      if (_minBalance <= int.parse(_walletBalance.balance!)) {
        if ((_minBalance + int.parse(_walletBalance.order!)) <=
            int.parse(_walletBalance.balance!)) {
          if (selectedAddress?.id != null) {
            subMap['adid'] = selectedAddress?.id;
          } else {
            showToast("Please retry");
            buttonController.reset();
          }
          buttonController.start();
          if (subMap['adid'] != null && subMap['adid'] != '') {
            placeSubscriptions(
              buttonController: buttonController,
              product: product,
              context: context,
              subDialog: subDialog,
              queryParams: subMap,
              startFrom: startFrom,
            );
          } else {
            showToast("Please Select the Address");
            buttonController.reset();
          }
        } else {
          minOrderDialog();
          buttonController.reset();
          showToast("Please recharge wallet");
        }
      } else {
        buttonController.reset();
        warnDialog();
      }
      setAppState(AppState.Idle);
    } catch (e, stacktrace) {
      buttonController.reset();
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
    }
  }

  Future<void> modifySubscription({
    required Map<String, dynamic> queryParams,
    required Product product,
    required BuildContext context,
    required String startFrom,
    required RoundedLoadingButtonController buttonController,
    required Future<Widget?> subDialog(String balance, String message),
  }) async {
    try {
      setAppState(AppState.Busy);

      var _response = await SubscriptionImplementation().modifySub(
        queryParams: queryParams,
      );
      _response.fold((error) => showToast(error.message), (returnMap) {
        if (returnMap['ResponseCode'] == 200) {
          buttonController.success();
          Map<String, dynamic> props = {
            "pname": product.pname,
            "start from": startFrom,
            "frequency": queryParams["frequency"],
            "quantity": queryParams["quantity"],
            'category_id': product.categoryId,
          };
          AppEventHandler.sendEvent(
            eventName: AppEvents.PRODUCT_MODIFIED,
            eventValue: props,
          );
          return Get.to(
            () => ProductRecommendScreen(
              message: returnMap['ResponseMsg'] ?? "Subscription Modified",
              doj: _walletBalance.doj!,
            ),
          );
        } else {
          Map<String, dynamic> props = {
            "pname": product.pname,
            "start from": startFrom,
            "frequency": queryParams["frequency"],
            "quantity": queryParams["quantity"],
            "fail reason": returnMap['ResponseMsg'],
          };
          AppEventHandler.sendEvent(
            eventName: AppEvents.PRODUCT_MODIFICATION_FAILED,
            eventValue: props,
          );
          buttonController.error();
          subDialog(_walletBalance.balance!, returnMap['ResponseMsg']);
        }
      });
      setAppState(AppState.Idle);
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
    }
  }

  Future<void> placeSubscriptions({
    required Map<String, dynamic> queryParams,
    required RoundedLoadingButtonController buttonController,
    required Product product,
    required BuildContext context,
    required String startFrom,
    required Future<Widget?> subDialog(String balance, String message),
  }) async {
    try {
      setAppState(AppState.Busy);

      var _response = await SubscriptionImplementation().placeSub(
        queryParams: queryParams,
      );
      _response.fold((error) => showToast(error.message), (returnMap) {
        if (returnMap['ResponseCode'] == 200) {
          buttonController.success();
          Map<String, dynamic> props = {
            "pname": product.pname,
            "start from": startFrom,
            "frequency": queryParams["frequency"],
            "quantity": queryParams["quantity"],
            'category_id': product.categoryId,
          };
          AppEventHandler.sendEvent(
            eventName: AppEvents.PRODUCT_SUBSCRIBED,
            eventValue: props,
          );
          return Get.to(
            () => ProductRecommendScreen(
              message: returnMap['ResponseMsg'] ?? "Subscription Created",
              doj: _walletBalance.doj!,
            ),
          );
        } else {
          Map<String, dynamic> props = {
            "pname": product.pname,
            "start from": startFrom,
            "frequency": queryParams["frequency"],
            "quantity": queryParams["quantity"],
            "fail reason": returnMap['ResponseMsg'],
          };
          AppEventHandler.sendEvent(
            eventName: AppEvents.PRODUCT_SUBSCRIPTION_FAILED,
            eventValue: props,
          );
          buttonController.error();
          subDialog(_walletBalance.balance!, returnMap['ResponseMsg']);
        }
      });
      setAppState(AppState.Idle);
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
    }
  }
}
