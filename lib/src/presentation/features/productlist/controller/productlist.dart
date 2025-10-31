import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/customvalidator.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/infrastructure/repositories/product.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:dartz/dartz.dart';

class ProductListController extends BaseController {
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();

  List<String> _allCategory = ["All"];
  List<String> get allCategory => _allCategory;

  List<String> _category = ["All"];
  List<String> get category => _category;

  List<Category> _categoryProduct = [];
  List<Category> get categoryProduct => _categoryProduct;

  List<Product> _product = [];
  List<Product> get product => _product;

  int _ind = 0;
  int get ind => _ind;

  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  initValue() {
    _allCategory = ["All"];
    _category = ["All"];
    _categoryProduct = [];
    _product = [];
    _ind = 0;
    _selectedIndex = 0;
    notifyListeners();
  }

  updateSelectedIndex(int value) {
    _selectedIndex = value;
    notifyListeners();
  }

  updateInd(int value) {
    _ind = value;
    notifyListeners();
  }

  Future<void> getHiveProducts(
      {required int index, required String catName}) async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      String? reg = await _sharedPreferencesService
          .getString(SpConstants.ADDRESS, defaultValue: '');
      Map<String, dynamic> args = {
        'isQuickLogin': false,
        'path': '/productlist',
        // 'region': reg,
      };
      _selectedIndex = 0;
      Either<ApiError, ProductCategory> _productResponse =
          await ProductImplementation().getLocalProducts();
      // Box productBox = await Hive.openBox("productCategory");
      // ProductCategory productCategoryBox =
      //     productBox.values.last as ProductCategory;
      _productResponse.fold((l) => showToast(l.message), (response) {
        _allCategory = ["All"];
        _category = ["All"];
        _categoryProduct = [];
        response.category!.forEach((cate) {
          cate.products = [];
          response.products!.forEach((product) {
            if (product.category == cate.name &&
                product.view == "1" &&
                reg == product.region) {
              cate.products!.add(product);
            }
          });
          _allCategory.add(cate.name!);
          // }
          if (cate.products!.length >= 1) {
            _category.add(cate.name!);
            _categoryProduct.add(cate);
          }
        });
        int catIndex = index;
        // if (catIndex > 0 && catIndex <= _category.length) {
        _ind = _category.indexOf(_category[catIndex]);
        _selectedIndex = _ind;
        // }
        if (!(AppValidator.isNullOrBlank(catName))) {
          _ind = _category.indexOf(catName);
          _selectedIndex = _ind;
        }
        _product = response.products!;
      });

      // if (!(cate.name!.contains("basket") ||
      //     cate.name!.contains("Basket"))) {

      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }
}
