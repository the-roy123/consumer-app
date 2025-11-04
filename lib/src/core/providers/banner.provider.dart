import 'package:dailymoo/src/core/models/banner.model.dart';
import 'package:dailymoo/src/core/repositories/banner.repository..dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:dailymoo/src/core/models/region.model.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';

final class BannerProvider extends ChangeNotifier {

    Map<String, List<BannerModel>> regionBannerMap = {};
    List<BannerModel> _currentBanners = [];
    List<BannerModel> get currentBanners => _currentBanners;
    List<RegionModel> _regionList = [];

    void setRegionList(List<RegionModel> regions) {
        _regionList = regions;
    }

    Future<void> setCurrentBanners(String regionName) async {
        if (regionBannerMap.containsKey(regionName.toString())) {
            _currentBanners = regionBannerMap[regionName.toString()]!;
            notifyListeners();
        } else {
          if (_regionList.isNotEmpty) {
              RegionModel region = _regionList.firstWhere((element) => element.name.toLowerCase() == regionName.toLowerCase());
              final BannerRepository bannerRepo = BannerRepository();
              Either<ApiError, List<BannerModel>> data =
                  await bannerRepo.getBannersByRegionId(int.parse(region.id));
              data.fold((error) {
                    setCurrentBanners(regionName);
                }, (banners) {
                  regionBannerMap[regionName.toString()] = banners;
                  _currentBanners = banners;
                  notifyListeners();
                }
              );
          }
      }
    }
}