import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/presentation/widgets/page_transitions.dart';
import '../../../../core/router.dart';
import 'grid_background_screen.dart';

class WidgetsRoute extends GoRouteData {
  WidgetsRoute();

  static const String routePath = '/widgets';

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
        leading: BackButton(),
        backgroundColor: Colors.transparent,
        title: Text('Widgets'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            ListTile(
              title: Text('Grid Background'),
              onTap: () {
                router.push(GridBackgroundRoute.routePath);
              },
            ),
          ],
        ),
      ),
    );
  }
}
