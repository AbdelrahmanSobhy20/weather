import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/models/weather_model.dart';

/// Displays the fetched weather data

class WeatherDisplayCard extends StatelessWidget {
  final WeatherModel weather;
  final bool isFromCache;

  const WeatherDisplayCard({
    super.key,
    required this.weather,
    this.isFromCache = false,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Colors.white.withOpacity(0.25)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isFromCache) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Stored data (offline)',
                    style: GoogleFonts.manrope(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              Text(
                '${weather.cityName}, ${weather.country}',
                textAlign: TextAlign.center,
                style: GoogleFonts.manrope(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),

              Image.network(
                weather.iconUrl,
                width: 90,
                height: 90,
                errorBuilder:
                    (context, error, stackTrace) => const Icon(
                      Icons.cloud_outlined,
                      size: 90,
                      color: Colors.white,
                    ),
              ),
              const SizedBox(height: 8),

              Text(
                '${weather.temperature.round()}°',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 72,
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
              const SizedBox(height: 4),

              Text(
                weather.description,
                style: GoogleFonts.manrope(
                  color: Colors.white.withOpacity(0.85),
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
