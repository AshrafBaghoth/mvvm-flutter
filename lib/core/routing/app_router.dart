import 'package:apisonic/core/presentation/home_screen.dart';
import 'package:flutter/material.dart';
import 'routers.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRouters.homeScreen:
        return MaterialPageRoute(builder: (_) =>  HomeScreen());
      
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}