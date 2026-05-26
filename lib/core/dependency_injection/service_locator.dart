import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../features/create_order/data/datasources/abstruct/product_datasource.dart';
import '../../features/create_order/data/datasources/product_local_datasource.dart';
import '../constants/api_links.dart';
import '../network/app_cancel_tokens.dart';
import '../network/app_dio.dart';
import '../network/general_api.dart';

final getItInstance = GetIt.instance;

initDependencyInjection() async {
  // // SharedPreferences
  // getItInstance.registerSingletonAsync<SharedPreferences>(
  //   () async => await SharedPreferences.getInstance(),
  // );

  // //  utils
  // getItInstance.registerLazySingleton<ResponsiveUtils>(
  //   () => ResponsiveUtils(),
  // );
  // getItInstance.registerLazySingleton<ResponsiveTextStyles>(
  //   () => ResponsiveTextStyles(getItInstance()),
  // );

  //  Dio
  getItInstance.registerLazySingleton<Dio>(
    () =>
        Dio(
            BaseOptions(
              baseUrl: ApiLinks.baseUrl,
              connectTimeout: const Duration(seconds: 30),
              receiveTimeout: const Duration(seconds: 30),
              sendTimeout: const Duration(seconds: 30),
            ),
          )
          ..interceptors.add(
            PrettyDioLogger(
              requestHeader: true,
              requestBody: true,
              responseHeader: true,
              responseBody: true,
              error: true,
              compact: true,
              enabled: kDebugMode,
              filter: (options, args) {
                if (options.path.contains('/posts')) return false;

                return !args.isResponse || !args.hasUint8ListData;
              },
            ),
          ),
  );

  //AppDio
  getItInstance.registerLazySingleton<AppDio>(() => AppDio(getItInstance()));

  //GeneralApi
  getItInstance.registerLazySingleton<GeneralApi>(
    () => GeneralApi(appDio: getItInstance()),
  );

  //Cancel tokens
  getItInstance.registerLazySingleton<AppCancelTokens>(() => AppCancelTokens());

  //ProductsRemoteDatasource
  getItInstance.registerLazySingleton<ProductDatasource>(
    () => ProductLocalDatasource(),
  );
}
