import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';

import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/core/models/region.model.dart';
import 'package:dailymoo/src/core/repositories/region.repository.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';

final class RegionProvider extends ChangeNotifier {
    String _currentRegionName = '';
    String get currentRegionName => _currentRegionName;

    List<RegionModel> _allRegions = [];
    List<RegionModel> get allRegions => _allRegions;

    RegionModel? _currentRegion;
    RegionModel? get currentRegion => _currentRegion;



    Future<void> setCurrentRegion() async {
        if (allRegions.isNotEmpty) {
            _allRegions.forEach((region) {
                if (region.name.toLowerCase() == _currentRegionName.toLowerCase()) {
                    _currentRegion = region;
                }
            });
            notifyListeners();
        }
    }

    Future<void> setRegionName(String name) async {
        SharedPreferencesService pref = getIt<SharedPreferencesService>();
        await pref.setString(SpConstants.ADDRESS, name);
        await pref.setBool(SpConstants.NEW_INTRO_USER, false);
        _currentRegionName = name;
        setCurrentRegion();
        notifyListeners();
    }

    void _initRegionName() async {
        SharedPreferencesService pref = getIt<SharedPreferencesService>();
        String? regionName = await pref.getString(SpConstants.ADDRESS);
        if (regionName != null) {
            _currentRegionName = regionName;
            notifyListeners();
        }
    }

    Future<void> setAllRegions() async {
        try {
            final RegionRepository regionRepo = RegionRepository();
            Either<ApiError, List<RegionModel>> data = await regionRepo.getRegions();
            data.fold((error) => {print('###########Set all regions error=${error}')},
            (regions) {
                _allRegions = regions;
                setCurrentRegion();
                notifyListeners();
            });
        } catch (e) {}
    }

    Future<void> initApp() async {
        setAllRegions();
        _initRegionName();
        setCurrentRegion();
        notifyListeners();
    }
}