// GENERATED CODE - run `dart run build_runner build --delete-conflicting-outputs`
// to regenerate. This file provides the same registrations as injectable would generate.

import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/constants/api_constants.dart';
import 'core/network/dio_client.dart';
import 'core/network/network_info.dart';
import 'core/network/network_info_impl.dart';
import 'features/cart/data/repositories/cart_repository_impl.dart';
import 'features/cart/domain/repositories/cart_repository.dart';
import 'features/cart/presentation/bloc/cart_bloc.dart';
import 'features/checkout/data/repositories/checkout_repository_impl.dart';
import 'features/checkout/domain/repositories/checkout_repository.dart';
import 'features/checkout/presentation/bloc/checkout_bloc.dart';
import 'features/product/data/datasources/product_local_data_source.dart';
import 'features/product/data/datasources/product_local_data_source_impl.dart';
import 'features/product/data/datasources/product_remote_data_source.dart';
import 'features/product/data/datasources/product_remote_data_source_impl.dart';
import 'features/product/data/repositories/product_repository_impl.dart';
import 'features/product/domain/repositories/product_repository.dart';
import 'features/product/domain/usecases/get_product_detail.dart';
import 'features/product/domain/usecases/get_products.dart';
import 'features/product/domain/usecases/search_products.dart';
import 'features/product/presentation/bloc/product_bloc.dart';

extension GetItInjectableX on GetIt {
  Future<GetIt> init({
    String? environment,
    EnvironmentFilter? environmentFilter,
  }) async {
    final gh = GetItHelper(this, environment, environmentFilter);

    // Core (from CoreModule)
    await gh.factoryAsync<SharedPreferences>(
      () => SharedPreferences.getInstance(),
      preResolve: true,
    );
    gh.lazySingleton<Connectivity>(() => Connectivity());
    gh.lazySingleton<Dio>(() => Dio(
          BaseOptions(
            connectTimeout: const Duration(
              milliseconds: ApiConstants.apiTimeout,
            ),
            receiveTimeout: const Duration(
              milliseconds: ApiConstants.apiTimeout,
            ),
          ),
        ));

    gh.lazySingleton<DioClient>(() => DioClient(get<Dio>()));
    gh.lazySingleton<NetworkInfo>(() => NetworkInfoImpl(get<Connectivity>()));

    // Product - Data
    gh.lazySingleton<ProductRemoteDataSource>(
      () => ProductRemoteDataSourceImpl(),
    );
    gh.lazySingleton<ProductLocalDataSource>(
      () => ProductLocalDataSourceImpl(),
    );
    gh.lazySingleton<ProductRepository>(
      () => ProductRepositoryImpl(get(), get()),
    );

    // Product - Domain
    gh.lazySingleton<GetProducts>(() => GetProducts(get()));
    gh.lazySingleton<GetProductDetail>(() => GetProductDetail(get()));
    gh.lazySingleton<SearchProducts>(() => SearchProducts(get()));

    // Product - Presentation
    gh.factory<ProductBloc>(() => ProductBloc(get(), get()));

    // Cart
    gh.lazySingleton<CartRepository>(() => CartRepositoryImpl());
    gh.factory<CartBloc>(() => CartBloc(get()));

    // Checkout
    gh.lazySingleton<CheckoutRepository>(() => CheckoutRepositoryImpl());
    gh.factory<CheckoutBloc>(() => CheckoutBloc(get()));

    return this;
  }
}

class GetItHelper {
  GetItHelper(this._getIt, this._environment, this._environmentFilter);

  final GetIt _getIt;
  // ignore: unused_field - reserved for environment-specific registration
  final String? _environment;
  // ignore: unused_field - reserved for environment filter
  final EnvironmentFilter? _environmentFilter;

  T get<T extends Object>({String? instanceName, dynamic param1, dynamic param2}) =>
      _getIt.get<T>(instanceName: instanceName);

  void factory<T extends Object>(
    T Function() factoryFunc, {
    String? instanceName,
    bool? signalsReady,
    DisposableFunc<T>? onDispose,
  }) {
    _getIt.registerFactory<T>(
      factoryFunc,
      instanceName: instanceName,
    );
  }

  void lazySingleton<T extends Object>(
    T Function() factoryFunc, {
    String? instanceName,
    bool? signalsReady,
    DisposableFunc<T>? onDispose,
  }) {
    _getIt.registerLazySingleton<T>(
      factoryFunc,
      instanceName: instanceName,
    );
  }

  Future<void> factoryAsync<T extends Object>(
    Future<T> Function() factoryFunc, {
    String? instanceName,
    bool? signalsReady,
    bool preResolve = false,
    DisposableFunc<T>? onDispose,
  }) async {
    if (preResolve) {
      final instance = await factoryFunc();
      _getIt.registerSingleton<T>(instance, instanceName: instanceName);
    } else {
      _getIt.registerFactoryAsync<T>(
        factoryFunc,
        instanceName: instanceName,
      );
    }
  }
}

typedef DisposableFunc<T> = FutureOr<void> Function(T param);
