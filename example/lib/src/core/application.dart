import 'dart:async';

import 'package:dwm/dwm.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'bootstrap/material.dart';
import 'dependencies.dart';
import 'logger.dart';

/// Create an Application.
Future<void> createApp() async {
  // await checkApplicationProtection();

  FlutterError.onError = (details) {
    logger.e(details.exceptionAsString(), stackTrace: details.stack);
    Zone.current.handleUncaughtError(details.exception, details.stack!);
  };

  return runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      // Initialize the dependencies.
      await Dependencies.ensureInitialized();

      if (defaultTargetPlatform == TargetPlatform.windows) {
        try {
          // Initialize the DWM plugin.
          await Dwm.ensureInitialized();

          // Set the Window Minimum Size
          await Dwm.setWindowMinSize(const Size(600, 600));
        } catch (e) {
          logger.e(e);
        }
      }

      if (kDebugMode) {
        Animate.restartOnHotReload = true;
      }

      runApp(const ProviderScope(child: MaterialBootstrap()));
    },
    (error, stackTrace) async {
      logger.e(error, stackTrace: stackTrace);
    },
  );
}
