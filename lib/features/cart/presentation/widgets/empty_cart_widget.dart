import 'dart:math' as math;

import 'package:elrasheedy_market/core/utils/app_imports.dart';
import 'package:elrasheedy_market/core/widgets/info_action_row.dart';
import 'package:elrasheedy_market/core/widgets/restaurant_background.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/app_color.dart';

class EmptyCartWidget extends StatefulWidget {
  const EmptyCartWidget({super.key, this.onBrowseMenu});

  final VoidCallback? onBrowseMenu;

  @override
  State<EmptyCartWidget> createState() => _EmptyCartWidgetState();
}

class _EmptyCartWidgetState extends State<EmptyCartWidget>
    with TickerProviderStateMixin {
  late final AnimationController _loop;
  late final AnimationController _enter;

  @override
  void initState() {
    super.initState();
    _loop = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
    _enter = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();
  }

  @override
  void dispose() {
    _loop.dispose();
    _enter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RestaurantBackground(
      child: Scaffold(
        backgroundColor: AppColor.transparent,
        body: Column(
          children: [
            const InfoActionRow(text: 'السلة'),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ---------- مشهد السفرة ----------
                      _Reveal(
                        controller: _enter,
                        begin: 0.0,
                        end: 0.6,
                        child: SizedBox(
                          width: 300,
                          height: 250,
                          child: CustomPaint(
                            painter: _TableScenePainter(_loop),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
      
                      // ---------- العنوان ----------
                      _Reveal(
                        controller: _enter,
                        begin: 0.25,
                        end: 0.7,
                        child: Text(
                          'سلتك فاضية',
                          style:StyleManager.font19Weight700
                        ),
                      ),
                      const SizedBox(height: 10),
      
                      // ---------- الوصف ----------
                      _Reveal(
                        controller: _enter,
                        begin: 0.35,
                        end: 0.8,
                        child: Text(
                          'السفرة مستنية.. اختار من أطباقنا '
                              'وإحنا نجهزها لك سخنة وطازة',
                          textAlign: TextAlign.center,
                          style:StyleManager.font12Weight500
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
//  ظهور تدريجي
// ============================================================
class _Reveal extends StatelessWidget {
  const _Reveal({
    required this.controller,
    required this.begin,
    required this.end,
    required this.child,
  });

  final AnimationController controller;
  final double begin;
  final double end;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final interval = Interval(begin, end);
    return AnimatedBuilder(
      animation: controller,
      child: child,
      builder: (context, child) {
        final t = Curves.easeOutCubic.transform(
          interval.transform(controller.value),
        );
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * 20),
            child: child,
          ),
        );
      },
    );
  }
}

// ============================================================
//  مشهد السفرة: لمبة + ترابيزة + كلوش + طبق + شوكة وسكينة
// ============================================================
class _TableScenePainter extends CustomPainter {
  _TableScenePainter(this.animation) : super(repaint: animation);

  final Animation<double> animation;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final t = animation.value;
    final tableY = h * 0.80;

    // ---------- هالة ضوء ناعمة من اللمبة ----------
    final glow = 0.5 + 0.5 * math.sin(t * 2 * math.pi);
    final lampC = Offset(w * 0.5, h * 0.17);
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.55),
      w * 0.46,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppColor.goldLight.withOpacity(0.28 + 0.08 * glow),
            AppColor.goldLight.withOpacity(0),
          ],
        ).createShader(
          Rect.fromCircle(center: Offset(w * 0.5, h * 0.55), radius: w * 0.46),
        ),
    );

    // ---------- اللمبة المعلقة ----------
    canvas.drawLine(
      Offset(w * 0.5, 0),
      Offset(w * 0.5, lampC.dy - 16),
      Paint()
        ..color = AppColor.mainColor
        ..strokeWidth = 2,
    );
    final shade = Path()
      ..moveTo(w * 0.5 - 8, lampC.dy - 16)
      ..lineTo(w * 0.5 + 8, lampC.dy - 16)
      ..lineTo(w * 0.5 + 30, lampC.dy + 10)
      ..lineTo(w * 0.5 - 30, lampC.dy + 10)
      ..close();
    canvas.drawPath(
      shade,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColor.secondaryColor, AppColor.mainColor],
        ).createShader(Rect.fromLTWH(w * 0.5 - 30, lampC.dy - 16, 60, 26)),
    );
    canvas.drawLine(
      Offset(w * 0.5 - 30, lampC.dy + 10),
      Offset(w * 0.5 + 30, lampC.dy + 10),
      Paint()
        ..color = AppColor.accentColor
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round,
    );
    // لمبة صغيرة منورة تحت الغطاء
    canvas.drawCircle(
      Offset(w * 0.5, lampC.dy + 13),
      5,
      Paint()..color = AppColor.goldLight.withOpacity(0.7 + 0.3 * glow),
    );

    // ---------- بخار ----------
    final clocheC = w * 0.5;
    for (int i = 0; i < 3; i++) {
      final phase = (t + i / 3) % 1.0;
      final opacity = math.sin(phase * math.pi) * 0.5;
      final x = clocheC - 14 + i * 14.0;
      final sway = math.sin((phase + i) * 2 * math.pi) * 4;
      final startY = h * 0.40 - phase * h * 0.05;
      final endY = startY - h * 0.15;
      final steam = Path()
        ..moveTo(x, startY)
        ..cubicTo(x - 8 + sway, startY - h * 0.05, x + 8 + sway,
            startY - h * 0.10, x + sway * 0.5, endY);
      canvas.drawPath(
        steam,
        Paint()
          ..color = AppColor.secondaryColor.withOpacity(opacity)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2
          ..strokeCap = StrokeCap.round,
      );
    }

    // ---------- ظل الترابيزة ----------
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, tableY + 16),
        width: w * 0.95,
        height: 12,
      ),
      Paint()..color = AppColor.mainColor.withOpacity(0.14),
    );

    // ---------- سطح الترابيزة ----------
    final top = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.02, tableY, w * 0.96, 11),
      const Radius.circular(6),
    );
    canvas.drawRRect(
      top,
      Paint()
        ..shader = const LinearGradient(
          colors: [AppColor.secondaryColor, AppColor.card],
        ).createShader(top.outerRect),
    );
    // رجلين الترابيزة
    final legPaint = Paint()..color = AppColor.card;
    canvas.drawRect(Rect.fromLTWH(w * 0.12, tableY + 11, 7, h * 0.12), legPaint);
    canvas.drawRect(Rect.fromLTWH(w * 0.88 - 7, tableY + 11, 7, h * 0.12), legPaint);

    // ---------- الكلوش (في النص) ----------
    final cw = w * 0.38;
    final cl = w * 0.5 - cw / 2;
    final cr = cl + cw;
    final domeTop = tableY - 78;
    final dome = Path()
      ..moveTo(cl, tableY - 7)
      ..cubicTo(cl, domeTop - 12, cr, domeTop - 12, cr, tableY - 7)
      ..close();
    canvas.drawPath(
      dome,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColor.accentColor, AppColor.secondaryColor],
        ).createShader(Rect.fromLTWH(cl, domeTop, cw, 80)),
    );
    // لمعة
    canvas.drawPath(
      Path()
        ..moveTo(cl + cw * 0.18, tableY - 24)
        ..quadraticBezierTo(
            cl + cw * 0.20, tableY - 52, cl + cw * 0.36, tableY - 62),
      Paint()
        ..color = AppColor.goldLight.withOpacity(0.8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round,
    );
    // حافة القبة
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cl - 4, tableY - 8, cw + 8, 6),
        const Radius.circular(3),
      ),
      Paint()..color = AppColor.goldLight,
    );
    // المقبض
    canvas.drawCircle(
      Offset(w * 0.5, domeTop - 6),
      6,
      Paint()..color = AppColor.goldLight,
    );
    canvas.drawCircle(
      Offset(w * 0.5, domeTop - 6),
      6,
      Paint()
        ..color = AppColor.mainColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3,
    );

    // ---------- طبق فاضي على الشمال ----------
    final plateC = Offset(w * 0.17, tableY - 6);
    canvas.drawOval(
      Rect.fromCenter(center: plateC, width: w * 0.22, height: 10),
      Paint()..color = AppColor.cardLight,
    );
    canvas.drawOval(
      Rect.fromCenter(center: plateC, width: w * 0.22, height: 10),
      Paint()
        ..color = AppColor.border
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
    canvas.drawOval(
      Rect.fromCenter(center: plateC, width: w * 0.12, height: 5),
      Paint()
        ..color = AppColor.divider
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    // ---------- شوكة وسكينة على اليمين ----------
    final cutlery = Paint()
      ..color = AppColor.secondaryColor
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;

    // سكينة
    final kx = w * 0.80;
    canvas.drawLine(Offset(kx, tableY - 4), Offset(kx, tableY - 42), cutlery);
    canvas.drawPath(
      Path()
        ..moveTo(kx, tableY - 42)
        ..quadraticBezierTo(kx + 8, tableY - 34, kx + 3, tableY - 22)
        ..lineTo(kx, tableY - 22)
        ..close(),
      Paint()..color = AppColor.secondaryColor,
    );

    // شوكة
    final fx = w * 0.88;
    canvas.drawLine(Offset(fx, tableY - 4), Offset(fx, tableY - 28), cutlery);
    for (final dx in [-4.0, 0.0, 4.0]) {
      canvas.drawLine(
        Offset(fx + dx, tableY - 28),
        Offset(fx + dx, tableY - 44),
        cutlery..strokeWidth = 1.8,
      );
    }
    canvas.drawLine(
      Offset(fx - 4, tableY - 28),
      Offset(fx + 4, tableY - 28),
      cutlery..strokeWidth = 1.8,
    );
  }

  @override
  bool shouldRepaint(covariant _TableScenePainter oldDelegate) => false;
}