import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ui_widgetz/ui_widgetz.dart';

import '../../../../core/presentation/widgets/page_transitions.dart';

class GridBackgroundRoute extends GoRouteData {
  GridBackgroundRoute();

  static const String routePath = '/widgets/grid-background';

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      ScreenTransitionPage(key: state.pageKey, child: const GridBackgroundScreen());
}

class GridBackgroundScreen extends HookConsumerWidget {
  const GridBackgroundScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        backgroundColor: Colors.transparent,
        title: Text('Grid Background'),
      ),
      body: Stack(
        children: <Widget>[
          Positioned.fill(
            child: GridBackground(
              gridColor: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black,
            ),
          ),
          Positioned.fill(
            child: Center(
              child: SvgPicture.asset(
                'assets/flutter.svg',
                width: 128,
                height: 128,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
