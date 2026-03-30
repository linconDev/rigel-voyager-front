// ignore_for_file: deprecated_member_use

import 'dart:math';
import 'package:flutter/material.dart';

class DistanceMapWidget extends StatelessWidget {
  final List<double> astroDistancesKm;
  final List<String> astroNames;

  const DistanceMapWidget({
    super.key,
    required this.astroDistancesKm,
    required this.astroNames,
  });

  static const double leoKm = 2000;
  static const double geoKm = 35786;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Fundo: imagem da Terra
        Positioned.fill(
          child: Image.asset('assets/earth.png', fit: BoxFit.cover),
        ),
        // Círculos de distância
        Positioned.fill(
          child: CustomPaint(
            painter: _DistanceCirclesPainter(
              leoKm: leoKm,
              geoKm: geoKm,
              astroDistances: astroDistancesKm,
            ),
          ),
        ),
        // Legenda
        Positioned(
          left: 16,
          bottom: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _legendEntry(Colors.green, 'LEO (2 000 km)'),
              _legendEntry(Colors.orange, 'GEO (35 786 km)'),
              for (var i = 0; i < astroNames.length && i < 3; i++)
                _legendEntry(
                  _palette[i % _palette.length],
                  '${astroNames[i]} (~${(astroDistancesKm[i] / 1000).toStringAsFixed(1)}k km)',
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _legendEntry(Color color, String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            Container(width: 16, height: 16, color: color),
            const SizedBox(width: 8),
            Text(text, style: const TextStyle(color: Colors.white)),
          ],
        ),
      );

  // Paleta de cores para asteroides
  static const List<Color> _palette = [
    Colors.red,
    Colors.purple,
    Colors.blue,
    Colors.teal,
    Colors.amber,
    Colors.cyan,
  ];
}

class _DistanceCirclesPainter extends CustomPainter {
  final double leoKm, geoKm;
  final List<double> astroDistances;

  _DistanceCirclesPainter({
    required this.leoKm,
    required this.geoKm,
    required this.astroDistances,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final center = Offset(size.width / 2, size.height / 2);

    // Determina a maior distância para normalização
    final maxDistance = <double>[leoKm, geoKm, ...astroDistances]
        .reduce(max);
    final scale = (size.width / 2) / maxDistance;

    void drawCircle(double km, Color color, {bool filled = false}) {
      final r = km * scale;
      if (filled) {
        final dotPaint = Paint()
          ..color = color
          ..style = PaintingStyle.fill;
        canvas.drawCircle(Offset(center.dx + r, center.dy), 4, dotPaint);
      } else {
        paint.color = color;
        canvas.drawCircle(center, r, paint);
      }
    }

    // Círculos fixos
    drawCircle(leoKm, Colors.green);
    drawCircle(geoKm, Colors.orange);

    // Círculos e pontos para cada asteroide
    for (var i = 0; i < astroDistances.length; i++) {
      final color = DistanceMapWidget._palette[i % DistanceMapWidget._palette.length]
          .withOpacity(0.8);
      drawCircle(astroDistances[i], color);
      drawCircle(astroDistances[i], color, filled: true);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}