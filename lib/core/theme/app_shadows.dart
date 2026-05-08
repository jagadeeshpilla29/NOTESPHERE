import 'package:flutter/material.dart';

class AppShadows {
  const AppShadows._();

  static List<BoxShadow> get card => [
        BoxShadow(
          color: const Color(0x332E2005),
          blurRadius: 30,
          offset: const Offset(0, 16),
        ),
        BoxShadow(
          color: Colors.white.withValues(alpha: 0.8),
          blurRadius: 10,
          offset: const Offset(-2, -2),
        ),
      ];
}
