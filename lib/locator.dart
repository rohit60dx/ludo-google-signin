import 'package:dio/dio.dart';

import 'package:get_it/get_it.dart';
import 'package:ludo_assignment/provider/challange_provider.dart';
import 'package:ludo_assignment/provider/login_provider.dart';
import 'package:ludo_assignment/provider/ludo_provider.dart';
import 'package:ludo_assignment/services/api_service.dart';

GetIt locator = GetIt.instance;

void setUpLocator() {
  locator.registerLazySingleton(() => Api());
  locator.registerFactory(() => LoginProvider());
  locator.registerFactory(() => ChallangeProvider());
  locator.registerFactory(() => LudoProvider());

  locator.registerLazySingleton<Dio>(() {
    Dio dio = Dio();
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        request: true,
        requestHeader: false,
        responseHeader: true,
      ),
    );
    return dio;
  });
}
