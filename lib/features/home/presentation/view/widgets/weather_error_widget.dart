import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Displays an error message (invalid city / no internet)

class WeatherErrorWidget extends StatelessWidget {
  final String message;

  const WeatherErrorWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.error_outline_rounded, color: Colors.white, size: 48),
        const SizedBox(height: 12),
        Text(
          message,
          textAlign: TextAlign.center,
          style: GoogleFonts.manrope(color: Colors.white, fontSize: 16),
        ),
      ],
    );
  }
}
