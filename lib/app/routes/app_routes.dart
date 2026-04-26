import 'package:flutter/material.dart';
import 'package:foodorder/features/admin/add_food_page.dart';
import 'package:foodorder/features/admin/admin_login_page.dart';
import 'package:foodorder/features/admin/home_admin_page.dart';
import 'package:foodorder/features/admin/orders_page.dart';
import 'package:foodorder/features/auth/login_page.dart';
import 'package:foodorder/features/auth/signup_page.dart';
import 'package:foodorder/features/home/bottom_nav.dart';
import 'package:foodorder/features/home/home_page.dart';
import 'package:foodorder/features/home/splash_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String signIn = '/signin';
  static const String signUp = '/signup';
  static const String home = '/home';
  static const String navBar = '/bottom-nav';

  // Admin routes
  static const String adminLogin = '/admin/login';
  static const String adminHome = '/admin/home';
  static const String adminOrders = '/admin/orders';
  static const String addFood = '/admin/add-food';

  static Map<String, WidgetBuilder> get routes => {
        splash: (_) => const SplashScreen(),
        signIn: (_) => const LoginPage(),
        signUp: (_) => const SignupPage(),
        home: (_) => const HomePage(),
        navBar: (_) => const BottomNav(),
        adminLogin: (_) => const AdminLoginPage(),
        adminHome: (_) => const HomeAdminPage(),
        adminOrders: (_) => const OrdersPage(),
        addFood: (_) => const AddFoodPage(),
      };
}
