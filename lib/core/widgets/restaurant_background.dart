import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../utils/app_color.dart';

/// خلفية مطعم قابلة لإعادة الاستخدام.
/// استخدمها كده:
///
/// Scaffold(
///   backgroundColor: Colors.transparent,
///   body: RestaurantBackground(child: ...),
/// )
class RestaurantBackground extends StatelessWidget {
  const RestaurantBackground({
    super.key,
    required this.child,
    this.baseColor = AppColor.background,
    this.iconColor = AppColor.border,
    this.iconOpacity = 0.16,
    this.spacing = 78,
    this.iconSize = 26,
    this.showVignette = false,
  });

  final Widget child;

  /// لون الخلفية الأساسي
  final Color baseColor;

  /// لون الأيقونات
  final Color iconColor;

  /// شفافية الأيقونات (0.10 هادي جدًا .. 0.25 واضح)
  final double iconOpacity;

  /// المسافة بين الأيقونات
  final double spacing;

  /// حجم الأيقونة
  final double iconSize;

  /// ظل دافي على الأطراف
  final bool showVignette;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: ColoredBox(color: baseColor)),
        Positioned.fill(
          child: RepaintBoundary(
            child: CustomPaint(
              painter: _FoodPatternPainter(
                color: iconColor.withOpacity(iconOpacity),
                spacing: spacing,
                iconSize: iconSize,
              ),
            ),
          ),
        ),
        if (showVignette)
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    radius: 1.1,
                    colors: [
                      AppColor.transparent,
                      AppColor.backgroundDark.withOpacity(0.55),
                    ],
                    stops: const [0.55, 1.0],
                  ),
                ),
              ),
            ),
          ),
        Positioned.fill(child: child),
      ],
    );
  }
}

class _FoodPatternPainter extends CustomPainter {
  const _FoodPatternPainter({
    required this.color,
    required this.spacing,
    required this.iconSize,
  });

  final Color color;
  final double spacing;
  final double iconSize;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final icons = <void Function(Canvas, Paint, double)>[
      _cloche,
      _forkKnife,
      _cup,
      _chili,
      _burger,
      _teaGlass,
    ];

    int row = 0;
    for (double y = spacing / 2; y < size.height + spacing; y += spacing) {
      final shift = row.isEven ? 0.0 : spacing / 2;
      int col = 0;
      for (double x = shift; x < size.width + spacing; x += spacing) {
        final index = (row * 2 + col) % icons.length;
        final angle = ((row + col) % 2 == 0 ? -1 : 1) * 0.2;

        canvas.save();
        canvas.translate(x, y);
        canvas.rotate(angle);
        icons[index](canvas, paint, iconSize);
        canvas.restore();
        col++;
      }
      row++;
    }
  }

  // كل أيقونة مرسومة حوالين النقطة (0,0) داخل مربع s × s

  void _cloche(Canvas c, Paint p, double s) {
    final r = s / 2;
    c.drawPath(
      Path()
        ..moveTo(-r, r * 0.45)
        ..cubicTo(-r, -r * 0.7, r, -r * 0.7, r, r * 0.45),
      p,
    );
    c.drawLine(Offset(-r * 1.15, r * 0.45), Offset(r * 1.15, r * 0.45), p);
    c.drawCircle(Offset(0, -r * 0.62), r * 0.12, p);
  }

  void _forkKnife(Canvas c, Paint p, double s) {
    final r = s / 2;
    // شوكة
    final fx = -r * 0.45;
    c.drawLine(Offset(fx, -r * 0.2), Offset(fx, r), p);
    for (final dx in [-r * 0.28, 0.0, r * 0.28]) {
      c.drawLine(Offset(fx + dx, -r), Offset(fx + dx, -r * 0.2), p);
    }
    c.drawLine(Offset(fx - r * 0.28, -r * 0.2), Offset(fx + r * 0.28, -r * 0.2), p);
    // سكينة
    final kx = r * 0.5;
    c.drawLine(Offset(kx, -r * 0.1), Offset(kx, r), p);
    c.drawPath(
      Path()
        ..moveTo(kx, -r)
        ..quadraticBezierTo(kx + r * 0.5, -r * 0.6, kx, -r * 0.1),
      p,
    );
  }

  void _cup(Canvas c, Paint p, double s) {
    final r = s / 2;
    c.drawPath(
      Path()
        ..moveTo(-r * 0.7, -r * 0.3)
        ..lineTo(-r * 0.55, r * 0.6)
        ..quadraticBezierTo(0, r * 0.85, r * 0.55, r * 0.6)
        ..lineTo(r * 0.7, -r * 0.3)
        ..close(),
      p,
    );
    c.drawArc(
      Rect.fromCenter(center: Offset(r * 0.85, r * 0.1), width: r * 0.7, height: r * 0.7),
      -math.pi / 2,
      math.pi,
      false,
      p,
    );
    // بخار
    for (final dx in [-r * 0.25, r * 0.25]) {
      c.drawPath(
        Path()
          ..moveTo(dx, -r * 0.5)
          ..quadraticBezierTo(dx - 4, -r * 0.75, dx, -r * 0.9),
        p,
      );
    }
  }

  void _chili(Canvas c, Paint p, double s) {
    final r = s / 2;
    c.drawPath(
      Path()
        ..moveTo(-r * 0.5, -r * 0.5)
        ..cubicTo(r * 0.9, -r * 0.5, r * 0.9, r * 0.7, -r * 0.2, r * 0.8)
        ..cubicTo(r * 0.3, r * 0.3, r * 0.1, -r * 0.1, -r * 0.5, -r * 0.5),
      p,
    );
    c.drawPath(
      Path()
        ..moveTo(-r * 0.5, -r * 0.5)
        ..quadraticBezierTo(-r * 0.7, -r * 0.8, -r * 0.35, -r * 0.95),
      p,
    );
  }

  void _burger(Canvas c, Paint p, double s) {
    final r = s / 2;
    // الرغيف العلوي
    c.drawPath(
      Path()
        ..moveTo(-r, -r * 0.1)
        ..cubicTo(-r, -r * 0.95, r, -r * 0.95, r, -r * 0.1)
        ..close(),
      p,
    );
    // الطبقة الوسطى
    c.drawPath(
      Path()
        ..moveTo(-r, r * 0.15)
        ..lineTo(-r * 0.6, r * 0.3)
        ..lineTo(-r * 0.2, r * 0.15)
        ..lineTo(r * 0.2, r * 0.3)
        ..lineTo(r * 0.6, r * 0.15)
        ..lineTo(r, r * 0.3),
      p,
    );
    // الرغيف السفلي
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(-r, r * 0.5, r, r * 0.85),
        Radius.circular(r * 0.2),
      ),
      p,
    );
  }

  void _teaGlass(Canvas c, Paint p, double s) {
    final r = s / 2;
    // كباية شاي (استكانة) بصحن
    c.drawPath(
      Path()
        ..moveTo(-r * 0.5, -r * 0.5)
        ..quadraticBezierTo(-r * 0.5, r * 0.3, 0, r * 0.4)
        ..quadraticBezierTo(r * 0.5, r * 0.3, r * 0.5, -r * 0.5)
        ..close(),
      p,
    );
    c.drawLine(Offset(-r * 0.9, r * 0.6), Offset(r * 0.9, r * 0.6), p);
    c.drawLine(Offset(-r * 0.3, r * 0.4), Offset(-r * 0.3, r * 0.6), p);
    c.drawLine(Offset(r * 0.3, r * 0.4), Offset(r * 0.3, r * 0.6), p);
    // شريحة ليمون / نعناع
    c.drawLine(Offset(r * 0.2, -r * 0.5), Offset(r * 0.55, -r * 0.95), p);
  }

  @override
  bool shouldRepaint(covariant _FoodPatternPainter old) =>
      old.color != color || old.spacing != spacing || old.iconSize != iconSize;
}