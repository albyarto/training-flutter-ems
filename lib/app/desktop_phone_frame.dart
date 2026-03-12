import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class DesktopPhoneFrame extends StatelessWidget {
  final Widget? child;

  const DesktopPhoneFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDesktop = !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.windows ||
            defaultTargetPlatform == TargetPlatform.macOS ||
            defaultTargetPlatform == TargetPlatform.linux);

    if (child == null) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWideWeb = kIsWeb && constraints.maxWidth >= 700;
        if (!isDesktop && !isWideWeb) return child!;

        const phoneWidth = 430.0;
        const phoneHeight = 932.0;

        final width = math.min(constraints.maxWidth, phoneWidth);
        final height = math.min(constraints.maxHeight, phoneHeight);

        return ColoredBox(
          color: const Color(0xFF0F0F12),
          child: Center(
            child: Card(
              elevation: 16,
              color: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: SizedBox(
                  width: width,
                  height: height,
                  child: ColoredBox(
                    color: Theme.of(context).colorScheme.surface,
                    child: child!,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
