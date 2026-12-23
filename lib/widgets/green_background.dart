import 'package:flutter/material.dart';

import '../core/theme.dart';

class GreenBackground extends StatelessWidget {
  const GreenBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(1, -0.6),
          radius: 1.3,
          colors: [Color(0xFF0E5C41), kBg],
        ),
      ),
      child: SizedBox.expand(child: SafeArea(child: child)),
    );
  }
}
