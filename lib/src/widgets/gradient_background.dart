import 'package:flutter/material.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;
  final List<Color>? colors;
  final List<double>? stops;

  const GradientBackground({
    super.key,
    required this.child,
    this.colors,
    this.stops,
  });

  @override
  Widget build(BuildContext context) {
    // Dark mode only - matching logo colors
    final defaultColors = [
      const Color(0xFF0b0f12), // Dark gray-black (logo background)
      const Color(0xFF111417), // Slightly lighter
      const Color(0xFF1a1f24), // Medium dark
    ];

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors ?? defaultColors,
          stops: stops,
        ),
      ),
      child: child,
    );
  }
}

