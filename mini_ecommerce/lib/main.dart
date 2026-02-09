import 'package:flutter/material.dart';

import 'app/app.dart';
import 'injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Environment from compile-time (e.g. flutter run --dart-define=ENV=production)
  const env = String.fromEnvironment('ENV', defaultValue: 'development');
  await configureDependencies(environment: env);

  runApp(const App());
}
