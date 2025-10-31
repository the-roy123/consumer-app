// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dailymoo/src/core/services/api_service.dart' as _i646;
import 'package:dailymoo/src/core/services/shared_preferences_service.dart'
    as _i96;
import 'package:dailymoo/src/core/services/third_party_service.dart' as _i441;
import 'package:dailymoo/src/core/services/toast_services.dart' as _i804;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init(_i174.GetIt getIt, {
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final thirdPartyService = _$ThirdPartyService();
    gh.factory<_i646.ApiService>(() => _i646.ApiService());
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => thirdPartyService.sharedPreferences,
      preResolve: true,
    );
    gh.factory<_i804.ToastService>(() => _i804.ToastService());
    gh.factory<_i96.SharedPreferencesService>(
      () => _i96.SharedPreferencesService(gh<_i460.SharedPreferences>()),
    );
    return this;
  }
}

class _$ThirdPartyService extends _i441.ThirdPartyService {}
