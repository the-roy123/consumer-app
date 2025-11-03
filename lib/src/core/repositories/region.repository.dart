import 'package:dailymoo/src/core/models/region.model.dart';
import 'package:dailymoo/src/core/services/Http.service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dartz/dartz.dart';

final class RegionRepository {
  Future<Either<ApiError, List<RegionModel>>> getRegions() async {
    final httpSrv = HttpService();
    try {
      final List<RegionModel> apiRegions = await httpSrv.getRegions();
      print('Region repo ${apiRegions}');
      return Right(apiRegions);
    } catch (e) {
      return Left(ApiError(message: e.toString()));
    }
  }
}