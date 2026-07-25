import 'package:flutter/material.dart';

/// Animated gradient background
class WeatherSkyBackground extends StatelessWidget {
  final String? condition;
  final Widget child;

  const WeatherSkyBackground({
    super.key,
    required this.condition,
    required this.child,
  });

  List<Color> _colorsForCondition(String? condition) {
    final c = (condition ?? '').toLowerCase();

    if (c.contains('rain') || c.contains('drizzle') || c.contains('storm')) {
      return const [Color(0xFF2C3E6B), Color(0xFF0D1B2A)];
    } else if (c.contains('cloud') || c.contains('overcast') || c.contains('mist') || c.contains('fog')) {
      return const [Color(0xFF78909C), Color(0xFF37474F)];
    } else if (c.contains('sun') || c.contains('clear')) {
      return const [Color(0xFFFFB74D), Color(0xFF4FC3F7)];
    }
    return const [Color(0xFF1B2A4A), Color(0xFF0A0E27)];
  }

  @override
  Widget build(BuildContext context) {
    final colors = _colorsForCondition(condition);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: child,
    );
  }
}