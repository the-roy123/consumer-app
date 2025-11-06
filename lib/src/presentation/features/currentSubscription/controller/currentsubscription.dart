import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/modify_subscription.dart';
import 'package:dailymoo/src/infrastructure/repositories/subscription.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dartz/dartz.dart';

import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/currentsubmodel.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/infrastructure/repositories/order.dart';
import 'package:dailymoo/src/infrastructure/repositories/product.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';

class CurrentSubscriptionController extends BaseController {
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();
  ProductCategory _productCategory = new ProductCategory(
    category: [],
    icons: [],
    products: [],
    regions: [],
  );
  ProductCategory get productCategory => _productCategory;

  CurrentSubscriptionModel _currOrders = CurrentSubscriptionModel(
    subscription: [],
  );
  CurrentSubscriptionModel get currOrders => _currOrders;

  String _accessToken = "";
  String get accessToken => _accessToken;

  ModifySubscription _modifySubscription = new ModifySubscription();
  ModifySubscription get modifySubscription => _modifySubscription;

  Product _product = new Product();
  Product get product => _product;

  updateSubscription(String subscriptionId, bool isPaused) {
    _currOrders.subscription!.forEach((subscription) {
      if (subscription!.id == subscriptionId) {
        subscription.status = !isPaused ? "Paused" : "Active";
      }
    });
    notifyListeners();
  }

  deleteSubscription(String subscriptionId) {
    _currOrders.subscription!.forEach((subscription) {
      if (subscription!.id == subscriptionId) {
        _currOrders.subscription!.remove(subscription);
      }
    });
    notifyListeners();
  }

  vacationSubscription() {
    _currOrders.subscription!.forEach((subscription) {
      subscription!.status = "Active";
    });
    notifyListeners();
  }

  Future<void> getProductFormHiveBox() async {
    try {
      setAppState(AppState.Busy);
      //showLoading();
      _accessToken = (await _sharedPreferencesService.getString(
        SpConstants.ACCESS_TOKEN,
        defaultValue: '',
      ))!;
      // Map<String, dynamic> args = {
      //   'isQuickLogin': false,
      //   'path': '/currentsubscription'
      // };
      Either<ApiError, ProductCategory> _productResponse =
          await ProductImplementation().getLocalProducts();
      _productResponse.fold(
        (error) => print(error.message),
        (product) => _productCategory = product,
      );
      // Box productBox = Hive.box("productCategory");
      // _productCategory = productBox.values.last as ProductCategory;

      setAppState(AppState.Idle);
      //closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      //closeLoading();
    }
  }

  Future<void> getCurrentOrders() async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      _currOrders = CurrentSubscriptionModel(subscription: []);
      await getProductFormHiveBox();
      Either<ApiError, CurrentSubscriptionModel> _currentSubResponse =
          await OrderImplementation().getCurrentOrders();
      _currentSubResponse.fold(
        (error) => print(error.message),
        (currenySub) => _currOrders = currenySub,
      );
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      print('%%%%%%%%%%%%%%%%%%%%%%%%%%%=error=${e}');
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }

  Future<bool> deleteVacation() async {
    bool result = false;
    try {
      setAppState(AppState.Busy);
      showLoading();
      Either<ApiError, bool> _currentSubResponse = await OrderImplementation()
          .deleteVacation();
      _currentSubResponse.fold((error) => showToast(error.message), (status) {
        vacationSubscription();
        result = true;
      });
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
    return result;
  }

  Future<void> getSubDetails({String? pid, String? sid}) async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      Either<ApiError, ModifySubscription> _modifySubResponse =
          await SubscriptionImplementation().getModifyDetails(
            pid: pid,
            sid: sid,
          );
      _modifySubResponse.fold(
        (error) => showToast(error.message),
        (subs) => _modifySubscription = subs,
      );
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }

  Future<void> getDataFromHiveBox({
    ProductCategory? productCategory,
    Subscription? subscription,
  }) async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      productCategory!.products!.forEach((e) {
        // if (e.id == subscription.product!.first.pid &&
        //     e.region == subscription.address?.first?["region"]) {
        //   _product = e;
        // }
        if (e.id == subscription?.product!.first.pid) {
          _product = e;
        }
        // else if (e.id == subscription.product!.first.pid) {
        //   _product = e;
        // }
      });
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }

  Future<bool> deleteSub({required String id}) async {
    bool result = false;
    try {
      setAppState(AppState.Busy);
      showLoading();
      Either<ApiError, bool> _modifySubResponse =
          await SubscriptionImplementation().deleteSub(id: id);
      _modifySubResponse.fold((error) => showToast(error.message), (status) {
        result = status;
        deleteSubscription(id);
      });
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
    return result;
  }

  Future<bool> updateSubStatus({
    required String pid,
    required String sid,
    required bool isPaused,
  }) async {
    bool result = false;
    try {
      setAppState(AppState.Busy);
      showLoading();
      Either<ApiError, bool> _modifySubResponse =
          await SubscriptionImplementation().updateSubStatus(
            pid: pid,
            sid: sid,
            isPaused: isPaused,
          );

      _modifySubResponse.fold((error) => showToast(error.message), (status) {
        updateSubscription(sid, isPaused);
        result = status;
      });
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
    return result;
  }
}
