import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/presentation/widgets/page_transitions.dart';

class ErrorRoute extends GoRouteData {
  ErrorRoute();

  static const String routePath = '/error';

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => ScreenTransitionPage(
    key: state.pageKey,
    child: ErrorScreen(error: state.error),
  );
}

class ErrorScreen extends ConsumerWidget {
  const ErrorScreen({this.error, super.key});

  final Exception? error;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: Scaffold(
        // appBar: AppBar(
        //   title: const Text('Error'),
        // ),
        body: Center(
          child: Column(
            mainAxisAlignment: .center,
            spacing: 8,
            children: <Widget>[
              const Text(
                'Page Not Found',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 24),
              ),
              const SizedBox(height: 16),
              Text(error?.toString() ?? 'page not found'),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => context.go('/'),
                // style: ThemeButtons.of(context).primary,
                child: const Text('Go to home page'),
              ),
              // Text(error?.toString() ?? 'An error occurred'),
              //
            ],
          ),
        ),
      ),
    );
  }
}
