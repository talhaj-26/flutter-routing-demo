import 'package:flutter/material.dart';
import 'package:routing_example/models/product.dart';
import 'package:routing_example/routes/app_routes.dart';
import 'package:routing_example/screens/product_details_screen.dart';
import 'package:routing_example/screens/profile_screen.dart';
import 'package:routing_example/widgets/custom_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = Product(
      id: 1,
      name: 'Mobile',
      description: 'A powerful mobile for gaming',
      price: 75000,
    );
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        title: const Text(
          'Home Screen',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF6548E8),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Routing Example by Four Different Buttons',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurpleAccent,
                ),
              ),

              const SizedBox(height: 30),

              CustomButton(
                title: 'Login Screen',
                icon: Icons.login,
                colors: const [Color(0xFF667EEA), Color(0xFF764BA2)],
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.login);
                },
              ),

              const SizedBox(height: 20),

              CustomButton(
                title: 'Dashboard Screen',
                icon: Icons.dashboard,
                colors: const [Color(0xFF11998E), Color(0xFF38EF7D)],
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.dashboard);
                },
              ),

              const SizedBox(height: 20),

              CustomButton(
                title: 'Profile Screen',
                icon: Icons.person,
                colors: const [Color(0xFFFF8008), Color(0xFFFFC837)],
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.profile);
                },
              ),

              const SizedBox(height: 20),

              CustomButton(
                title: 'product_details Screen',
                icon: Icons.person,
                colors: const [Color.fromARGB(255, 226, 105, 19), Color.fromARGB(255, 111, 28, 245)],
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ProductDetailsScreen(product: product),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              CustomButton(
                title: 'Settings Screen',
                icon: Icons.settings,
                colors: const [Color(0xFFFC466B), Color(0xFF3F5EFB)],
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.settings);
                },
              ),

              const SizedBox(height: 20),

              CustomButton(
                title: 'PushReplacement() - profile',
                icon: Icons.push_pin,
                colors: const [
                  Color.fromARGB(255, 20, 166, 210),
                  Color.fromARGB(255, 190, 23, 216),
                ],
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
