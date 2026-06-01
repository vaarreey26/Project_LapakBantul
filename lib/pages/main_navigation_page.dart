import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'home_page.dart';
import 'layanan_keliling_page.dart';
import 'pbb_page.dart';
import 'detail_sppt_page.dart';


class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int currentPageIndex = 0;

  Future<void> _handleLogout() async {
  await FirebaseAuth.instance.signOut();

  if (!mounted) return;

  Navigator.pushNamedAndRemoveUntil(
    context,
    '/login',
    (route) => false,
  );
}

  // LIST HALAMAN
  final List<Widget> pages = const [
    HomePage(),
    LayananKelilingPage(),
    PbbPage(),
    DetailSpptPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // HALAMAN
      body: Stack(
        children: [
          pages[currentPageIndex],

          if (currentPageIndex == 0)
            Positioned(
              top: 10,
              right: 50,
              child: SafeArea(
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.logout, color: Colors.black),
                    onPressed: _handleLogout,
                  ),
                ),
              ),
            ),
        ],
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: NavigationBar(
        height: 72,

        selectedIndex: currentPageIndex,

        indicatorColor: const Color(0xFF0E3A5D),

        backgroundColor: Colors.white,

        surfaceTintColor: Colors.white,

        shadowColor: Colors.black12,

        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,

        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },

        destinations: const [
          // HOME
          NavigationDestination(
            selectedIcon: Icon(Icons.home, color: Colors.white),
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),

          // LAYANAN
          NavigationDestination(
            selectedIcon: Icon(Icons.local_shipping, color: Colors.white),
            icon: Icon(Icons.local_shipping_outlined),
            label: 'Layanan',
          ),

          // PBB
          NavigationDestination(
            selectedIcon: Icon(Icons.description, color: Colors.white),
            icon: Icon(Icons.description_outlined),
            label: 'PBB',
          ),

          // DETAIL
          NavigationDestination(
            selectedIcon: Icon(Icons.receipt_long, color: Colors.white),
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Detail',
          ),
        ],
      ),
    );
  }
}
