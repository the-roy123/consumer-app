import 'dart:convert';

// import 'package:hive/hive.dart';

import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/infrastructure/models/product/recommend.dart';
import 'package:dailymoo/src/infrastructure/repositories/localdb.dart';
// import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dartz/dartz.dart';

abstract class ProductRepository {
  Future<Either<ApiError, ProductCategory>> getProductList();
  Future<Either<ApiError, RecommendModel>> productRecommendtion();
  Future<Either<ApiError, ProductCategory>> getLocalProducts();
}

class ProductImplementation implements ProductRepository {
  final ApiService _apiService = getIt<ApiService>();
  final SharedPreferencesService _sharedPreferencesService =
      getIt<SharedPreferencesService>();

  Future<Either<ApiError, ProductCategory>> getProductList() async {
    try {
      String? _appVersion = await _sharedPreferencesService.getString(
        SpConstants.APP_VERSION,
        defaultValue: "",
      );
      String _region =
          await _sharedPreferencesService.getString(SpConstants.ADDRESS) ?? '';

      String _type =
          await _sharedPreferencesService.getString(
            SpConstants.CUSTOMER_TYPE,
            defaultValue: "1",
          ) ??
          '1';
      Map<String, String> queryParameter = {
        'region': _region,
        'v': _appVersion!,
        'type': _type,
      };

      ProductCategory productCategory;
      // final Box<ProductCategory> productCategoryBox =
      //     await Hive.openBox('productCategory');
      // if (productCategoryBox.values.length > 0) {
      //   for (int i = 0; i < productCategoryBox.values.length - 1; i++) {
      //     productCategoryBox.deleteAt(i);
      //   }
      // }
      var response = await (await _apiService.getDioClient()).get(
        ApiService.PRODUCT_REGION,
        queryParameters: queryParameter,
      );
      var responseMap = json.decode(response.data);
      if (responseMap["ResponseCode"].toString() == "200") {
        await _sharedPreferencesService.setBool(
          SpConstants.UPDATE_PRODUCT,
          true,
        );
        productCategory = ProductCategory.fromJson(responseMap["response"]);
        await LocalDb().insertJson(
          data: json.encode(responseMap["response"]).toString(),
        );
        // Box<ProductCategory> _productCategoryBox =
        //     await Hive.openBox('productCategory');
        // await _productCategoryBox.add(productCategory);
        return Right(productCategory);
      } else {
        return Left(ApiError(message: "No Products"));
      }
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  @override
  Future<Either<ApiError, RecommendModel>> productRecommendtion() async {
    try {
      String? _appVersion = await _sharedPreferencesService.getString(
        SpConstants.APP_VERSION,
        defaultValue: "",
      );
      String? _accessToken = await _sharedPreferencesService.getString(
        SpConstants.ACCESS_TOKEN,
        defaultValue: "",
      );
      if (_accessToken!.isNotEmpty) {
        var queryParams = {'access_token': _accessToken, 'v': _appVersion};
        var response = await (await _apiService.getDioClient()).get(
          ApiService.PRODUCT_RECOMMEND,
          queryParameters: queryParams,
        );
        Map<String, dynamic> _responseMap = json.decode(response.data);
        if (_responseMap["ResponseCode"] == 200) {
          return Right(RecommendModel.fromJson(_responseMap["response"]));
        } else {
          return Left(ApiError(message: "Can't get recommendation response"));
        }
      } else {
        return Left(ApiError(message: "No access token"));
      }
    } catch (e, stacktrace) {
      print(e);
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }

  // Future<Either<ApiError, ProductCategory>> getHomeHiveProducts() async {
  //   try {
  //     //Box<ProductCategory> productBox = await Hive.openBox("productCategory");
  //     ProductCategory productCategoryBox = new ProductCategory(
  //         category: [], icons: [], products: [], regions: []);
  //     // if (productBox.isEmpty) {
  //     //   return await getProductList();
  //     // }
  //     //productCategoryBox = productBox.values.last;
  //     return Right(productCategoryBox);
  //   } catch (e, stacktrace) {
  //     _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
  //     return Left(ApiError(message: "Something Went wrong"));
  //   }
  // }

  // Future<Either<ApiError, ProductCategory>> getHiveProducts() async {
  //   try {
  //     //Box<ProductCategory> productBox = Hive.box("productCategory");
  //     ProductCategory productCategoryBox = new ProductCategory(
  //         category: [], icons: [], products: [], regions: []);
  //     // if (productBox.isEmpty) {
  //     //   return await getProductList();
  //     // }
  //     //productCategoryBox = productBox.values.last;
  //     return Right(productCategoryBox);
  //   } catch (e, stacktrace) {
  //     _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
  //     return Left(ApiError(message: "Something Went wrong"));
  //   }
  // }

  Future<Either<ApiError, ProductCategory>> getLocalProducts() async {
    try {
      ProductCategory productCategoryBox = new ProductCategory(
        category: [],
        icons: [],
        products: [],
        regions: [],
      );
      productCategoryBox = await LocalDb().getProductCategory();
      return Right(productCategoryBox);
    } catch (e, stacktrace) {
      _apiService.sendErrorReport(error: e, stackTrace: stacktrace);
      return Left(ApiError(message: "Something Went wrong"));
    }
  }
}
