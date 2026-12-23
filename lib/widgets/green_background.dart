import 'package:flutter/material.dart';

import '../core/theme.dart';

class GreenBackground extends StatelessWidget {
  const GreenBackground({super.key, required this.child});

  final Widget child;

  Widget _glow(Alignment alignment, Color color) {
    return Align(
      alignment: alignment,
      child: Container(
        width: 360,
        height: 360,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withValues(alpha: 0)],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: kBg,
      child: Stack(
        fit: StackFit.expand,
        children: [
          _glow(const Alignment(2.2, -0.7), const Color(0x8C10B981)),
          _glow(const Alignment(-2.4, 0.3), const Color(0x662DD4BF)),
          _glow(const Alignment(1.6, 1.2), const Color(0x4484CC16)),
          SafeArea(child: child),
        ],
      ),
    );
  }
}
