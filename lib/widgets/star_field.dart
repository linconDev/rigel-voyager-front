// ignore_for_file: deprecated_member_use

import 'dart:math';
import 'package:flutter/material.dart';

class StarField extends StatelessWidget {
  final int starCount;
  const StarField({super.key, this.starCount = 200});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _StarFieldPainter(starCount),
    );
  }
}

class _StarFieldPainter extends CustomPainter {
  final int starCount;
  final Random _random = Random();

  _StarFieldPainter(this.starCount);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(0.8);
    for (int i = 0; i < starCount; i++) {
      final offset = Offset(
        _random.nextDouble() * size.width,
        _random.nextDouble() * size.height,
      );
      final radius = _random.nextDouble() * 1.5 + 0.5;
      canvas.drawCircle(offset, radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
