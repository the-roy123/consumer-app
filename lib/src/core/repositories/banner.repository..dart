import 'package:dailymoo/src/core/models/banner.model.dart';
import 'package:dailymoo/src/core/services/Http.service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dartz/dartz.dart';

final class BannerRepository {

    Future <Either<ApiError, List<BannerModel>>> getBannersByRegionId(int regionId) async {
        final httpSrv = HttpService();
        try {
            final List<BannerModel> apiBanners = await httpSrv.getBannersByRegionId(regionId);
            print('###########repo${apiBanners}');
            return Right(apiBanners);
        } catch (e) {
            print('###########error${e}');
            throw Exception(ApiError(message: e.toString()));
        }
    }
}