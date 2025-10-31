import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'injection.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<GetIt> configureInjection(String environment) async {
    return await getIt.init(getIt, environment: environment);
}

abstract class Env {
  static const dev = 'dev';
  static const qa = 'qa';
  static const prod = 'prod';
}
