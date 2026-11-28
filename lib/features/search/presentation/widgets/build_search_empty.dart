import 'dart:math' as math;
import '../../../../core/utils/app_imports.dart';

class BuildSearchEmpty extends StatelessWidget {
  final String? query;
  const BuildSearchEmpty({super.key, this.query});

  @override
  Widget build(BuildContext context) {
    final q = query?.trim() ?? '';
    final size = 110.w.clamp(95.0, 130.0);

    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: TweenAnimationBuilder<double>(
          // الـ key بيعيد الأنيميشن مع كل كلمة بحث جديدة
          key: ValueKey(q),
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 900),
          builder: (context, v, _) {
            final appear = Curves.easeOutCubic.transform(v);
            // هزة خفيفة بتهدى لحد ما تقف
            final shake = math.sin(v * math.pi * 5) * (1 - v) * 0.25;

            return Opacity(
              opacity: appear,
              child: Transform.translate(
                offset: Offset(0, 16 * (1 - appear)),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Transform.rotate(
                        angle: shake,
                        child: Container(
                          width: size,
                          height: size,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColor.cardLight,
                          ),
                          child: Icon(
                            Icons.search_off_rounded,
                            size: 48.sp,
                            color: AppColor.accentColor,
                          ),
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Text('مفيش نتايج', style: StyleManager.font19Weight700),
                      SizedBox(height: 8.h),
                      Text(
                        q.isEmpty
                            ? 'جرب تكتب كلمة تانية'
                            : 'مالقيناش حاجة باسم "$q"',
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: StyleManager.font13Weight400,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}