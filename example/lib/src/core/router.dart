import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../features/error/presentation/screens/error_screen.dart';
import '../features/home/presentation/screens/home_screen.dart';
import '../features/widgets/presentation/screens/grid_background_screen.dart';
import '../features/widgets/presentation/screens/widgets_screen.dart';

/// Application Router.
final router = AppRouter().config;

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
const scaffoldWithNavBar = ValueKey<String>('ScaffoldWithNavBar');

class AppRouter {
  factory AppRouter() => _instance;

  AppRouter._();

  static final _instance = AppRouter._();

  static final GoRouter _config = GoRouter(
    // debugLogDiagnostics: true,
    navigatorKey: rootNavigatorKey,
    // initialLocation: DashboardRoute.routePath,
    initialLocation: HomeRoute.routePath,
    routes: <RouteBase>[
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: HomeRoute.routePath,
        pageBuilder: (context, state) => HomeRoute().buildPage(context, state),
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: WidgetsRoute.routePath,
        pageBuilder: (context, state) => WidgetsRoute().buildPage(context, state),
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: GridBackgroundRoute.routePath,
        pageBuilder: (context, state) => GridBackgroundRoute().buildPage(context, state),
      ),
    ],
    errorPageBuilder: (context, state) => ErrorRoute().buildPage(context, state),
  );

  GoRouter get config => _config;
}
