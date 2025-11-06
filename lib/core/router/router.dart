import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rick_morty/features/favorites/presentation/pages/favorites.dart';
import 'package:rick_morty/features/main/presentation/pages/main.dart';
import 'package:rick_morty/features/scaffild_with_nav_bar.dart/scaffold_with_nav_bar.dart';
import 'package:rick_morty/features/settings/presentation/pages/settings.dart';
import 'package:rick_morty/injection.dart';
import 'package:talker_flutter/talker_flutter.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);
final GlobalKey<NavigatorState> _mainNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'mainNav',
);

final GlobalKey<NavigatorState> _favoritesNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'favoritesNav');
final GlobalKey<NavigatorState> _settingsNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'settingsNav');

class AppRouter {
  final GoRouter router = GoRouter(
    observers: [TalkerRouteObserver(getIt<Talker>())],
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/main',
    routes: <RouteBase>[
      StatefulShellRoute.indexedStack(
        builder:
            (
              BuildContext context,
              GoRouterState state,
              StatefulNavigationShell navigationShell,
            ) {
              return ScaffoldWithNavBar(navigationShell: navigationShell);
            },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            observers: [TalkerRouteObserver(getIt<Talker>())],
            navigatorKey: _mainNavigatorKey,
            routes: <RouteBase>[
              GoRoute(
                path: '/main',
                builder: (BuildContext context, GoRouterState state) =>
                    const MainPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            observers: [TalkerRouteObserver(getIt<Talker>())],
            navigatorKey: _favoritesNavigatorKey,
            routes: <RouteBase>[
              GoRoute(
                path: '/favorites',
                builder: (BuildContext context, GoRouterState state) =>
                    const FavoritesPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            observers: [TalkerRouteObserver(getIt<Talker>())],
            navigatorKey: _settingsNavigatorKey,
            routes: <RouteBase>[
              GoRoute(
                path: '/settings',
                builder: (BuildContext context, GoRouterState state) =>
                    const SettingsPage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
