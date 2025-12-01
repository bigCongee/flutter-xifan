// lib/pages/main_tab_page.dart
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainTabPage extends StatelessWidget {
  final Widget child;
  final String location;

  const MainTabPage({super.key, required this.child, required this.location});

  @override
  Widget build(BuildContext context) {
    int index = 0;
    if (location.startsWith('/device'))
      index = 1;
    else if (location.startsWith('/mall'))
      index = 2;
    else if (location.startsWith('/me'))
      index = 3;

    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        fixedColor: Colors.blue,
        type: BottomNavigationBarType.fixed,
        currentIndex: index,
        onTap: (i) {
          final tabs = ['/home', '/device', '/mall', '/me'];
          context.go(tabs[i]);
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'.tr()),
          BottomNavigationBarItem(icon: Icon(Icons.devices),label: 'device'.tr()),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart),label: 'mall'.tr()),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'me'.tr()),
        ],
      ),
    );
  }
}
