import 'package:flutter/material.dart';
import 'package:flutter_application/async_module/movie_screen.dart';
import 'package:flutter_application/async_module/popular_people_screen.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'product_screen.dart';
import 'package:flutter_application/async_module/settings_screen.dart';
import 'search_screen.dart';

class ParentScreen extends StatelessWidget {
  const ParentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Persistent Bottom Navigation Bar Demo',
      home: PersistentTabView(
        tabs: [
          PersistentTabConfig(
            screen: const PopularPeopleScreen(),
            item: ItemConfig(
              icon: const Icon(Icons.person),
              title: "Person",
              activeForegroundColor: Theme.of(context).colorScheme.primary,
            ),
          ),
          PersistentTabConfig(
            screen: const MovieScreen(),
            item: ItemConfig(
              icon: const Icon(Icons.movie),
              title: "Movies",
              activeForegroundColor: Theme.of(context).colorScheme.primary,
            ),
          ),
          PersistentTabConfig(
            screen: ProductScreen(),
            item: ItemConfig(
              icon: const Icon(Icons.home),
              title: "Home",
              activeForegroundColor: Theme.of(context).colorScheme.primary,
            ),
          ),
          PersistentTabConfig(
            screen: SearchScreen(),
            item: ItemConfig(
              icon: const Icon(Icons.search),
              title: "Search",
              activeForegroundColor: Theme.of(context).colorScheme.primary,
            ),
          ),
          PersistentTabConfig(
            screen: SettingsScreen(),
            item: ItemConfig(
              icon: const Icon(Icons.settings),
              title: "Settings",
              activeForegroundColor: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
        navBarBuilder: (navBarConfig) => Style1BottomNavBar(
          navBarConfig: navBarConfig,
          navBarDecoration: NavBarDecoration(
            color: Theme.of(context).colorScheme.onInverseSurface,
          ),
        ),
      ),
    );
  }
}
