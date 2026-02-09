/// Application environment.
enum Environment {
  development,
  staging,
  production,
}

/// Environment and app configuration (API URLs, feature flags, etc.).
class EnvConfig {
  EnvConfig({
    Environment environment = Environment.development,
    String? supabaseUrl,
    String? supabaseAnonKey,
  })  : _environment = environment,
        _supabaseUrl = supabaseUrl ?? '',
        _supabaseAnonKey = supabaseAnonKey ?? '';

  final Environment _environment;
  final String _supabaseUrl;
  final String _supabaseAnonKey;

  Environment get environment => _environment;
  String get supabaseUrl => _supabaseUrl;
  String get supabaseAnonKey => _supabaseAnonKey;
  bool get isProduction => _environment == Environment.production;
  bool get isDevelopment => _environment == Environment.development;
}
