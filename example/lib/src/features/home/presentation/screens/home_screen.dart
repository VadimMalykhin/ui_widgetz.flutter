import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/presentation/widgets/page_transitions.dart';
import '../../../../core/router.dart';
import '../../../widgets/presentation/screens/widgets_screen.dart';

class HomeRoute extends GoRouteData {
  HomeRoute();

  static const String routePath = '/';

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      ScreenTransitionPage(key: state.pageKey, child: const HomeScreen());
}

class HomeScreen extends HookConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('UI Widgets'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            ListTile(
              title: Text('Widgets'),
              onTap: () {
                router.push(WidgetsRoute.routePath);
              },
            ),
          ],
        ),
      ),
    );
  }
}
