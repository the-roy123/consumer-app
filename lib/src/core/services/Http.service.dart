import 'dart:convert';
import 'dart:io';

import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/models/address.model.dart';
import 'package:dailymoo/src/core/models/address_list.model.dart';
import 'package:dailymoo/src/core/models/banner.model.dart';
import 'package:dailymoo/src/core/models/region.model.dart';
import 'package:dailymoo/src/core/models/region_check.model.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

@injectable
final class HttpService {
  // Future<List<ProductModel>> getProductsByRegionId(int regionId) async {
  //   final Dio dio = await this._getDioClient();
  //   try {
  //     final response = await dio.get('/products', queryParameters: {
  //       'region_id': regionId,
  //     });
  //     final List<ProductModel> products = [];
  //     if (response.data["ResponseCode"] != 200) {
  //       throw Exception(response.data['ResponseMsg']);
  //     }
  //     ((response.data["response"]) as List<dynamic>).forEach((element) {
  //       print('######---product ${element}');
  //       products.add(ProductModel.fromJson(element));
  //     });
  //     return products;
  //   } catch (e) {
  //     throw Exception('Error while fetching product detail. ${e}');
  //   }
  // }

  Future<List<BannerModel>> getBannersByRegionId(int regionId) async {
    final Dio dio = await _getDioClient();
    try {
      final response = await dio.get(
        '/banners',
        queryParameters: {'region_id': regionId},
      );
      final List<BannerModel> banners = [];
      if (response.data["ResponseCode"] != 200) {
        throw Exception(response.data['ResponseMsg']);
      }
      ((response.data["response"]) as List<dynamic>).forEach((element) {
        banners.add(BannerModel.fromJson(element));
      });
      return banners;
    } catch (e) {
      throw Exception('Error while fetching banner detail. ${e}');
    }
  }

  Future<List<RegionModel>> getRegions() async {
    final Dio dio = await _getDioClient();
    try {
      final response = await dio.get('/regions');
      final List<RegionModel> regions = [];
      ((response.data) as List<dynamic>).forEach((element) {
        regions.add(RegionModel.fromJson(element));
      });
      return regions;
    } catch (e) {
      throw Exception('Error while fetching regions. ${e}');
    }
  }

  Future<List<Address>> getAddresses() async {
    final Dio dio = await _getDioClient();
    try {
      final response = await dio.get('/address/list');

      if (response.data["ResponseCode"] != 200) {
        throw Exception(response.data['ResponseMsg']);
      }

      // parse the response using your AddressList model
      final addressList = AddressList.fromJson(response.data);
      return addressList.response;
    } catch (e) {
      throw Exception('Error while fetching addresses. ${e}');
    }
  }

  Future<RegionCheckModel> checkRegionFromLatLng(
    double latitude,
    double longitude,
    String regionName,
  ) async {
    final Dio dio = await _getDioClient();
    final SharedPreferences cache = getIt<SharedPreferences>();
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String? token = await cache.getString(SpConstants.ACCESS_TOKEN);
    try {
      final formData = FormData.fromMap({
        "latitude": latitude.toString(),
        "longitude": longitude.toString(),
        "current_region": regionName,
        "access_token": token ?? '',
      });
      final response = await dio.post('/address/check-regions', data: formData);
      if (response.data["ResponseCode"] != 200) {
        throw Exception(response.data['ResponseMsg']);
      }
      final regionCheck = RegionCheckModel.fromJson(response.data['response']);
      return regionCheck;
    } catch (e) {
      throw Exception('Error while fetching addresses. ${e}');
    }
  }

  Future<AddressModel> addNewAddress(AddressModel addr) async {
    final Dio dio = await _getDioClient();
    try {
      final response = await dio.post('/address/add', data: addr.toJson());
      if (response.data["status"] != 'OK') {
        throw Exception(response.data['message']);
      }
      final address = AddressModel.fromJson(response.data['data']);
      return address;
    } catch (e) {
      throw Exception('Somethig went wrong.');
    }
  }

  Future<AddressModel> editAddress(AddressModel addr) async {
    final Dio dio = await _getDioClient();
    try {
      final response = await dio.post('/address/edit', data: addr.toJson());
      if (response.data["status"] != 'OK') {
        throw Exception(response.data['message']);
      }
      final address = AddressModel.fromJson(response.data['data']);
      return address;
    } catch (e) {
      throw Exception('Somethig went wrong.');
    }
  }

  Future<Map<String, dynamic>> getPermission() async {
    final Dio dio = await _getDioClient();
    try {
      final response = await dio.get('/permission');
      if (response.data["status"] != 'OK') {
        throw Exception(response.data['message']);
      }
      return response.data['data'];
    } catch (e) {
      throw Exception('Somethig went wrong.');
    }
  }

  Future<List<AddressModel>> listAddress() async {
    final Dio dio = await _getDioClient();
    try {
      final response = await dio.get('/address/list');
      if (response.data["status"] != 'OK') {
        throw Exception(response.data['message']);
      }
      List<AddressModel> addresses = (response.data['data'] as List)
          .map((item) => AddressModel.fromJson(item))
          .toList();
      return addresses;
    } catch (e) {
      print("##################error=${e}");
      throw Exception('Somethig went wrong.');
    }
  }

  Map<String, String> _getUrlConfig() {
    switch (AppConstants.ENV) {
      case 'PROD':
        return {
          'apiUrl': 'https://api.dailymoo.in/app',
          'assetUrl': 'https://asset.dailymoo.in',
        };
      default:
        return {
          'apiUrl': 'https://apidev.dailymoo.in/app/v1.1',
          'assetUrl': 'https://apidev.dailymoo.in/assets',
        };
    }
  }

  Future<Dio> _getDioClient() async {
    final Dio dio = Dio();
    final SharedPreferences cache = getIt<SharedPreferences>();
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String? token = cache.getString(SpConstants.ACCESS_TOKEN);
    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json;charset=UTF-8',
      'Accept': 'application/json',
      'X-APP-VERSION': packageInfo.version,
      'X-DEVICE-OS': Platform.operatingSystem,
      'X-BUILD': packageInfo.buildNumber,
    };
    if (token != null) requestHeaders['X-ACCESS-TOKEN'] = token;
    Map<String, String> config = _getUrlConfig();
    dio.options.baseUrl = config['apiUrl'].toString();
    dio.options.headers.addAll(requestHeaders);
    dio.interceptors.clear();
    if (AppConstants.ENV != 'PROD') {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 90,
        ),
      );
    }
    return dio;
  }
}
