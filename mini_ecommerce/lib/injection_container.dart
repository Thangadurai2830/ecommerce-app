import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'core/config/env_config.dart';
import 'features/cart/domain/repositories/cart_repository.dart';
import 'features/cart/presentation/bloc/cart_bloc.dart';
import 'features/checkout/domain/repositories/checkout_repository.dart';
import 'features/checkout/presentation/bloc/checkout_bloc.dart';
import 'features/product/domain/repositories/product_repository.dart';
import 'features/product/domain/usecases/get_products.dart';
import 'features/product/presentation/bloc/product_bloc.dart';
import 'injection_container.config.dart';

/// Global GetIt instance. Use [sl] for backward compatibility.
final getIt = GetIt.instance;

/// Alias for [getIt] (Step 1 compatibility).
GetIt get sl => getIt;

/// Configures all dependencies. Call once at app startup (e.g. in main()).
/// Use [environment] for environment-specific registrations (e.g. dev/staging/prod).
Future<void> configureDependencies({
  String? environment,
  EnvironmentFilter? environmentFilter,
}) async {
  getIt.registerSingleton<EnvConfig>(EnvConfig());
  await getIt.init(
    environment: environment,
    environmentFilter: environmentFilter,
  );
  _registerManualDependencies();
}

/// Manual registrations that cannot be code-generated (e.g. async third-party init).
void _registerManualDependencies() {
  // Example: getIt.registerFactoryAsync<FirebaseAnalytics>(() async {
  //   await Firebase.initializeApp();
  //   return FirebaseAnalytics.instance;
  // });
}

/// Call in debug to ensure all key dependencies resolve (Step 2.10).
void validateDependencies() {
  try {
    getIt<EnvConfig>();
    getIt.get<ProductRepository>();
    getIt.get<GetProducts>();
    getIt.get<ProductBloc>();
    getIt.get<CartRepository>();
    getIt.get<CartBloc>();
    getIt.get<CheckoutRepository>();
    getIt.get<CheckoutBloc>();
    assert(true, 'All dependencies registered');
  } catch (e) {
    assert(false, 'Missing dependency: $e');
  }
}
