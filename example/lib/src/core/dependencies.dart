import 'dart:io';

import 'package:get_it/get_it.dart';
import 'package:path_provider/path_provider.dart';

final I = GetIt.I;

final class Dependencies {
  factory Dependencies() => _instance;

  Dependencies._();

  static final _instance = Dependencies._();

  static Dependencies get instance => _instance;

  /// Ensure initialized.
  static Future<void> ensureInitialized() async {
    I
    /// Application data directory.
    .registerSingleton<Directory>(
      await getApplicationSupportDirectory(),
      instanceName: 'applicationSupportDirectory',
    );
  }
}
