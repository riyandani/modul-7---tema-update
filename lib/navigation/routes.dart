import 'package:go_router/go_router.dart';
import 'package:ppbl2026/gesture/gesture_example.dart';
import 'package:ppbl2026/navigation/SearchScreen.dart';
import 'package:ppbl2026/navigation/detail.dart';
import 'package:ppbl2026/navigation/nav_rail.dart';
import 'package:ppbl2026/navigation/nav_sidebar.dart';
import 'package:ppbl2026/navigation/nav_tab_bar.dart';
import 'package:ppbl2026/navigation/nav_custom_menu.dart';
import 'package:ppbl2026/navigation/second_screen.dart';
import 'package:ppbl2026/navigation/third_screen.dart';

final GoRouter routeList = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const GestureExample(),
    ),
    // Route with a path parameter (:id)
    GoRoute(
      path: '/details/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return DetailScreen(id: id);
      },
    ),

    GoRoute(
      // /search?q=keyword&sort=kriteria
      path: '/search',
      builder: (context, state) {
        final searchTerm = state.uri.queryParameters['q'] ?? '';
        final sortBy = state.uri.queryParameters['sort'] ?? 'relevance';

        return Searchscreen(query: searchTerm, sort: sortBy);
      },
    ),

    GoRoute(
        path: '/sidebar',
        builder: (context, state){
          return SideBarExample();
        }
    ),

    GoRoute(
      path: '/navrail',
      builder: (context, state){
        return NavRail();
      }
    ),

    // New Navigation Routes
    GoRoute(
      path: '/tab-bar',
      builder: (context, state) {
        return const NavTabBar();
      }
    ),

    GoRoute(
      path: '/custom-menu',
      builder: (context, state) {
        return const NavCustomMenu();
      }
    ),

    // Second & Third Screens
    GoRoute(
      path: '/second',
      builder: (context, state) => const SecondScreen(),
    ),
    GoRoute(
      path: '/third',
      builder: (context, state) => const ThirdScreen(),
    ),

  ],
);