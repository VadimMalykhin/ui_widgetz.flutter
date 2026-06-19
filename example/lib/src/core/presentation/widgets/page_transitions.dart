import 'package:flutter/material.dart';

/// [ScreenTransitionPage]
class ScreenTransitionPage extends Page {
  const ScreenTransitionPage({required this.child, super.key});

  final Widget child;

  @override
  Route createRoute(BuildContext context) => PageRouteBuilder(
    settings: this,
    pageBuilder: (_, _, _) => child,
    allowSnapshotting: false,
    fullscreenDialog: true,
    opaque: false,
    requestFocus: true,
    reverseTransitionDuration: Duration.zero,
    transitionDuration: Duration.zero,
  );
}
