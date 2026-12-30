import 'package:flutter/material.dart';
import 'package:routing_example/models/product.dart';
import 'package:routing_example/routes/app_routes.dart';
import 'package:routing_example/screens/home_screen.dart';
import 'package:routing_example/screens/login_screen.dart';
import 'package:routing_example/screens/dashboard_screen.dart';
import 'package:routing_example/screens/product_details_screen.dart';
import 'package:routing_example/screens/profile_screen.dart';
import 'package:routing_example/screens/settings_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Routing Example',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomeScreen(),
      routes: {
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.dashboard: (context) => const DashboardScreen(),
        AppRoutes.profile: (context) => const ProfileScreen(),
        AppRoutes.settings: (context) => const SettingsScreen(),
        AppRoutes.productDetails: (context) {
          final product = ModalRoute.of(context)!.settings.arguments as Product;
          return ProductDetailsScreen(product: product);
        },
      },
    );
  }
}
