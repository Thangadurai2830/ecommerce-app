import 'package:flutter/material.dart';

import 'app_router.dart';

/// Generates [Route] from [RouteSettings] (used by MaterialApp.onGenerateRoute).
Route<dynamic>? generateRoute(RouteSettings settings) {
  return AppRouter.onGenerateRoute(settings);
}
