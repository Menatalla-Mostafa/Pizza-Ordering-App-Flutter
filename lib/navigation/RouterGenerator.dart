import 'package:flutter/material.dart';
import '../screens/signup.dart';
import '../screens/login.dart';
import '../model/PizzaItem.dart';
import '../screens/cart.dart'; // Updated name
import '../screens/details.dart';
import '../screens/home.dart';
import 'AppRoutes.dart';

class RouterGenerator {
  static Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const PizzaHomeScreen());

      case AppRoutes.details:
        final args = settings.arguments as PizzaItem;
        return MaterialPageRoute(
          builder: (_) => PizzaDetailsScreen(item: args),
        );

      case AppRoutes.cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());

      case AppRoutes.signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());

      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}