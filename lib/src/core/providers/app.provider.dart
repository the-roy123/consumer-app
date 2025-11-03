import 'package:dailymoo/src/core/models/address_list.model.dart';
import 'package:dailymoo/src/core/models/banner.model.dart';
import 'package:dailymoo/src/core/models/region.model.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/core/repositories/address_list.repository.dart';
import 'package:dailymoo/src/core/repositories/banner.repository..dart';
import 'package:dailymoo/src/infrastructure/repositories/config.dart';
import 'package:dailymoo/src/infrastructure/repositories/product.dart';
import 'package:dailymoo/src/core/repositories/region.repository.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/features/profilesettings/controller/profilesetting.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

final class AppProvider extends ChangeNotifier {
  String _currentRegionName = '';
  String get currentRegionName => _currentRegionName;

  List<RegionModel> _allRegions = [];
  List<RegionModel> get allRegions => _allRegions;

  Map<String, List<BannerModel>> regionBannerMap = {};

  List<BannerModel> _currentBanners = [];
  List<BannerModel> get currentBanners => _currentBanners;

  List<Address> _currentAddress = [];
  List<Address> get currentAddress => _currentAddress;

  // Add vpa and region properties
  String? _vpa;
  String? get vpa => _vpa;

  String _region = '';
  String get region => _region;

  // Add ProfileSettingController instance
  final ProfileSettingController _profileSettingController =
      ProfileSettingController();

  void setBanners(String regionName) async {
    if (this.regionBannerMap.containsKey(regionName.toString())) {
      this._currentBanners = regionBannerMap[regionName.toString()]!;
      notifyListeners();
    } else {
      if (allRegions.length > 0) {
        RegionModel region = this
            ._allRegions
            .filter((element) => element.name == regionName)
            .toList()
            .first;
        final BannerRepository bannerRepo = BannerRepository();
        Either<ApiError, List<BannerModel>> data =
            await bannerRepo.getBannersByRegionId(int.parse(region.id));
        data.fold((error) {
          this.setBanners(regionName);
        }, (banners) {
          this.regionBannerMap[regionName.toString()] = banners;
          this._currentBanners = banners;
          notifyListeners();
        });
      }
    }
  }

  Future<void> setRegionName(String name) async {
    SharedPreferencesService pref = getIt<SharedPreferencesService>();
    await pref.setString(SpConstants.ADDRESS, name);
    await pref.setBool(SpConstants.NEW_INTRO_USER, false);
    await getConfig();
    await getProducts();
    this._currentRegionName = name;
    this.setBanners(name);
    notifyListeners();
  }

  void _initRegionName() async {
    SharedPreferencesService pref = getIt<SharedPreferencesService>();
    String? regionName = await pref.getString(SpConstants.ADDRESS);
    if (regionName != null) {
      this._currentRegionName = regionName;
      this.setBanners(regionName);
      notifyListeners();
    }
  }

  Future<void> setAllRegions() async {
    try {
      final RegionRepository regionRepo = RegionRepository();
      Either<ApiError, List<RegionModel>> data = await regionRepo.getRegions();
      data.fold((error) => {print('###########Set all regions error=${error}')},
          (regions) {
        print('############${regions}');
        this._allRegions = regions;
        notifyListeners();
      });
    } catch (e) {}
  }

  Future<void> setAllAddresses() async {
    final AddressListRepository addressRepo = AddressListRepository();
    Either<ApiError, List<Address>> result = await addressRepo.getAddresses();

    result.fold(
      (error) => debugPrint('Failed to fetch addresses: ${error.message}'),
      (data) {
        _currentAddress = data;
        notifyListeners();
        print('Addresses fetched: $_currentAddress');
      },
    );
  }

  Future<void> initApp() async {
    this.setAllRegions();
    this.setAllAddresses();
    this._initRegionName();
    this.refreshProfile();
    // final profile = await _profileSettingController.getProfileData();
    // _vpa = profile?.profile?.vpa;
    // // _region = profile!.profile!.address!.first!.region!;
    // _region = (profile?.profile?.address?.isNotEmpty == true &&
    //         profile!.profile!.address!.first!.region?.isNotEmpty == true)
    //     ? profile.profile!.address!.first!.region!
    //     : '';
    notifyListeners();
  }

  Future<void> refreshProfile() async {
    final profile = await _profileSettingController.getProfileData();
    // _vpa = profile?.profile?.vpa;
    // _region = profile!.profile!.address!.first!.region!;
    // (profile?.profile?.address?.isNotEmpty == true &&
    //         profile!.profile!.address!.first!.region?.isNotEmpty == true)
    //     ? profile.profile!.address!.first!.region!
    //     : '';
    notifyListeners();
    print('###### Profile Refreshed ${_vpa} ${_region}');
  }

  Future<void> getConfig() async {
    SharedPreferencesService pref = getIt<SharedPreferencesService>();
    try {
      var _response = await ConfigImplementation().getConfigs();
      _response.fold(
        (error) => debugPrint(error.message),
        (config) async {
          String? _address = await pref.getString(SpConstants.ADDRESS);
          if (config.regCutoff!.containsKey(_address)) {
            await pref.setString(
                SpConstants.CUTOFF, config.regCutoff![_address]);
          } else {
            await pref.setString(SpConstants.CUTOFF, config.cutoff!);
          }
          String productVersion = (await pref
              .getString(SpConstants.LAST_PRODUCT_UPDATE, defaultValue: ""))!;
          if (productVersion != config.productVersion) {
            await pref.setString(SpConstants.LAST_PRODUCT_UPDATE,
                config.productVersion == null ? "" : config.productVersion!);
            await pref.setBool(SpConstants.UPDATE_PRODUCT, true);
          } else {
            await pref.setBool(SpConstants.UPDATE_PRODUCT, false);
          }
          await pref.setString(
              SpConstants.PRODUCT_REFRESH, config.productRefresh!);
          //customer care number
          await pref.setString(SpConstants.CC_NUMBER, config.ccnumber!);
          //customer support url
          await pref.setString(SpConstants.CC_URL, config.ccurl!);
        },
      );
    } catch (e) {
      // sendBugReport(error: e, stacktrace: stacktrace);
    }
  }

  Future<void> getProducts() async {
    try {
      await ProductImplementation().getProductList();
    } catch (e) {
      // sendBugReport(error: e, stacktrace: stacktrace);
      // setAppState(AppState.Idle);
      // closeLoading();
    }
  }
}