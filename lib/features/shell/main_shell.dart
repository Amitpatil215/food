import 'package:flutter/material.dart';
import 'package:food/features/home/home_screen.dart';
import 'package:food/features/plan/plan_screen.dart';
import 'package:food/features/search/search_screen.dart';
import 'package:provider/provider.dart';
import 'package:food/providers/navigation_provider.dart';

/// Root shell with bottom navigation (Home · Search · Plan).
class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavigationProvider>();

    return Scaffold(
      body: IndexedStack(
        index: nav.currentIndex,
        children: [
          const HomeScreen(),
          SearchScreen(autofocus: nav.searchAutofocus),
          const PlanScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: nav.currentIndex,
        onDestinationSelected: nav.setIndex,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            selectedIcon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon: Icon(Icons.calendar_today),
            label: 'Plan',
          ),
        ],
      ),
    );
  }
}
