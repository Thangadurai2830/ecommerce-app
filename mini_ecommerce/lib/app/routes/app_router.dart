import 'package:flutter/material.dart';

import 'route_names.dart';

/// App router – define routes and generate Route in later steps.
class AppRouter {
  AppRouter._();

  static const String initialRoute = RouteNames.home;

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.home:
        // Return MaterialPageRoute to home when implemented
        return null;
      case RouteNames.productList:
        return null;
      case RouteNames.cart:
        return null;
      case RouteNames.checkout:
        return null;
      default:
        return null;
    }
  }
}
