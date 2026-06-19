import 'package:dwm/dwm.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../router.dart';

class MaterialBootstrap extends HookConsumerWidget {
  const MaterialBootstrap({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Dwm.setThemeMode(DwmThemeMode.dark);
    Dwm.setColorScheme(
      DwmColorScheme.dark(
        caption: const Color(0xff0a0a0a),
        captionInactive: const Color(0xff0a0a0a),
        text: const Color(0xffFFFFFF),
        textInactive: const Color(0xff6e6e6e),
        border: const Color(0xff191919),
        borderInactive: const Color(0xff191919),
      ),
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      themeAnimationStyle: AnimationStyle.noAnimation,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: Color(0xff0a0a0a),
        colorScheme: ColorScheme.dark(),
      ),
      localeResolutionCallback: (locale, supportedLocales) => locale,
      scrollBehavior: const ScrollBehavior().copyWith(
        overscroll: false,
        multitouchDragStrategy: MultitouchDragStrategy.sumAllPointers,
      ),
      routerConfig: router,
    );
  }
}
