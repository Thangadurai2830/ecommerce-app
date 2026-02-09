# Mini E-Commerce App

Flutter e-commerce app built with **Clean Architecture**, **BLoC** state management, **Supabase**, **get_it** dependency injection, and SOLID principles.

## Architecture

- **Clean Architecture**: Domain → Data → Presentation with dependency rule (inward).
- **State management**: BLoC/Cubit per feature.
- **Dependency injection**: get_it (service locator).

## Project Structure

```
lib/
├── core/                          # Shared across entire app
│   ├── config/                    # env_config (Environment, EnvConfig)
│   ├── constants/                 # app_constants, api_constants, asset_constants, route_constants, string_constants
│   ├── dependency_injection/      # core_di (CoreModule: Dio, Connectivity, SharedPreferences)
│   ├── errors/                    # exceptions, failures, error_handler
│   ├── network/                   # dio_client, network_info, network_info_impl, interceptors
│   ├── theme/                     # app_theme, text_styles, color_palette, dimens
│   ├── utils/                     # extensions, validators, formatters, logger
│   └── widgets/                   # buttons, dialogs, loaders, empty_states
├── features/
│   ├── product/                   # data (datasources, models, repositories), domain (entities, repositories, usecases), presentation (bloc, pages, widgets)
│   ├── cart/
│   └── checkout/
├── app/
│   ├── app.dart                   # Main app widget
│   ├── routes/                    # app_router, route_generator, route_names
│   └── widgets/                  # app_scaffold, error_screen
├── main.dart                      # Entry point
└── injection_container.dart      # Dependency injection (get_it) setup
```

## Getting Started

1. Clone the repository.
2. Copy `.env.example` to `.env` (and optionally `.env.staging` / `.env.production`).
3. Update environment variables (Supabase URL, anon key).
4. Run:
   ```bash
   flutter pub get
   flutter pub run build_runner build --delete-conflicting-outputs
   flutter run
   ```

## Code Generation

- Use **build_runner** for Freezed, json_serializable, injectable (when used).
- Development: `flutter pub run build_runner watch --delete-conflicting-outputs`
- One-time: `flutter pub run build_runner build --delete-conflicting-outputs`
- Clean: `flutter clean && flutter pub get && flutter pub run build_runner build`

## Naming Conventions

- **Files**: `snake_case.dart` (e.g. `product_list_page.dart`, `feature_name_bloc.dart`).
- **Classes**: `PascalCase`.
- **Constants**: `UPPER_CASE` or `camelCase` in const classes.
- **Variables / functions**: `camelCase`.
- **Folders**: `lowercase_with_underscores`.

## Dependency Injection (Step 2)

- **GetIt** + **Injectable**: `getIt` / `sl` in `injection_container.dart`.
- **Registration order**: Core (Dio, Connectivity, SharedPreferences) → Data sources → Repositories → Use cases → BLoC (factory).
- **CoreModule** (`core/dependency_injection/core_di.dart`): Dio, Connectivity, `@preResolve` SharedPreferences.
- **Feature DI**: Product, Cart, Checkout use `@LazySingleton(as: Interface)` and `@injectable` on BLoCs.
- **Environment**: `configureDependencies(environment: String.fromEnvironment('ENV', defaultValue: 'development'))`.
- **Tests**: `test/test_injection_container.dart` – `configureTestDependencies()` resets GetIt and registers mocks.
- **Validation**: Call `validateDependencies()` in debug to ensure all key types resolve.

## Verification Checklist (Step 1)

- [x] Flutter project created successfully
- [x] Dependencies in pubspec.yaml
- [x] Clean Architecture folder structure
- [x] Environment files (.env, .env.example, .env.staging, .env.production)
- [x] .gitignore configured
- [x] build.yaml for code generation
- [x] analysis_options.yaml configured
- [x] README and naming conventions documented

## Verification Checklist (Step 2)

- [x] GetIt instance (getIt / sl)
- [x] Injectable annotations on repositories, use cases, BLoCs, data sources
- [x] CoreModule and injection_container.config.dart
- [x] Dependencies registered in order (core → data → domain → presentation)
- [x] Environment passed to configureDependencies
- [x] Test DI (configureTestDependencies, getIt.reset())
- [x] Widget tree uses getIt/sl for BlocProvider (app.dart, cart_page)
- [x] Async init (SharedPreferences @preResolve)
- [x] validateDependencies() for debugging
