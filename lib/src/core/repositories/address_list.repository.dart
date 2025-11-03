import 'package:dailymoo/src/core/models/address_list.model.dart';
import 'package:dailymoo/src/core/services/Http.service.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dartz/dartz.dart';

final class AddressListRepository {
  Future<Either<ApiError, List<Address>>> getAddresses() async {
    final httpSrv = HttpService();
    try {
      final List<Address> addressValues = await httpSrv.getAddresses();
      print('Address info ${addressValues}');
      return Right(addressValues);
    } catch (e) {
      return Left(ApiError(message: e.toString()));
    }
  }
}