
import 'package:flutter/material.dart';

void main() {
  runApp(const DrawerEx());
}

class DrawerEx extends StatelessWidget {
  const DrawerEx({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Drawer Example',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainPage(title: 'Home Page', selectedIndex: 0);
  }
}

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainPage(title: 'Products Page', selectedIndex: 2);
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainPage(title: 'Profile Page', selectedIndex: 1);
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainPage(title: 'Settings Page', selectedIndex: 3);
  }
}

class MainPage extends StatelessWidget {
  final String title;
  final int selectedIndex;

  const MainPage({
    super.key,
    required this.title,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FB),
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF183B4E),
        elevation: 0,
      ),
      drawer: AppDrawer(selectedIndex: selectedIndex),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _pageIcon(selectedIndex),
              size: 75,
              color: const Color(0xFF0097A7),
            ),
            const SizedBox(height: 18),
            Text(
              'Welcome to $title',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF183B4E),
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _pageIcon(int index) {
    switch (index) {
      case 1:
        return Icons.person_rounded;
      case 2:
        return Icons.shopping_bag_rounded;
      case 3:
        return Icons.settings_rounded;
      default:
        return Icons.home_rounded;
    }
  }
}

class AppDrawer extends StatelessWidget {
  final int selectedIndex;

  const AppDrawer({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 300,
      backgroundColor: Colors.white,
      child: Column(
        children: [
          // Drawer Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(22, 60, 22, 25),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF006064),
                  Color(0xFF00ACC1),
                  Color(0xFF26C6DA),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(35),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white,
                      width: 2,
                    ),
                  ),
                  child: const CircleAvatar(
                    radius: 38,
                    backgroundColor: Colors.white,
                    backgroundImage: NetworkImage(
                      'https://img.magnific.com/premium-vector/flat-illustration-young-male-avatar_505024-1103.jpg?semt=ais_hybrid&w=740&q=80',
                    ),
                  ),
                ),
                const SizedBox(height: 17),
                const Text(
                  'Talha Jubayer',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'talhaj2027@gmail.com',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 15),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Personal Account',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 22),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'MENU',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: Colors.grey,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _drawerItem(
            context,
            icon: Icons.home_rounded,
            title: 'Home',
            index: 0,
          ),
          _drawerItem(
            context,
            icon: Icons.person_rounded,
            title: 'Profile',
            index: 1,
          ),
          _drawerItem(
            context,
            icon: Icons.shopping_bag_rounded,
            title: 'Products',
            index: 2,
          ),
          _drawerItem(
            context,
            icon: Icons.settings_rounded,
            title: 'Settings',
            index: 3,
          ),

          const Spacer(),

          const Divider(indent: 22, endIndent: 22),

          Padding(
            padding: const EdgeInsets.fromLTRB(22, 8, 22, 25),
            child: Row(
              children: [
                const Icon(
                  Icons.info_outline_rounded,
                  color: Colors.grey,
                  size: 20,
                ),
                const SizedBox(width: 12),
                const Text(
                  'Drawer Example',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
                const Spacer(),
                Text(
                  'v1.0.0',
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required int index,
  }) {
    final bool isSelected = selectedIndex == index;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 4,
      ),
      child: ListTile(
        onTap: () {
          Navigator.pop(context);

          if (!isSelected) {
            Widget page;

            switch (index) {
              case 1:
                page = const ProfilePage();
                break;
              case 2:
                page = const ProductsPage();
                break;
              case 3:
                page = const SettingsPage();
                break;
              default:
                page = const HomePage();
            }

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => page),
            );
          }
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        selected: isSelected,
        selectedTileColor: const Color(0xFFE0F7FA),
        leading: Icon(
          icon,
          color: isSelected
              ? const Color(0xFF00838F)
              : Colors.blueGrey,
          size: 23,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            color: isSelected
                ? const Color(0xFF006064)
                : const Color(0xFF455A64),
          ),
        ),
        trailing: isSelected
            ? const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: Color(0xFF00838F),
              )
            : null,
      ),
    );
  }
}