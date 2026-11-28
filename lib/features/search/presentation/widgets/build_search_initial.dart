import '../../../../core/utils/app_imports.dart';

class BuildSearchInitial extends StatefulWidget {
  const BuildSearchInitial({super.key});

  @override
  State<BuildSearchInitial> createState() => _BuildSearchInitialState();
}

class _BuildSearchInitialState extends State<BuildSearchInitial>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  )..repeat();

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = 200.w.clamp(170.0, 230.0);

    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOutCubic,
          builder: (context, v, child) => Opacity(
            opacity: v,
            child: Transform.translate(
              offset: Offset(0, 16 * (1 - v)),
              child: child,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RepaintBoundary(
                child: SizedBox(
                  width: size,
                  height: size,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // حلقتين بيكبروا ويختفوا ورا بعض
                      _PulseRing(animation: _pulse, size: size, delay: 0),
                      _PulseRing(animation: _pulse, size: size, delay: 0.5),
                      Container(
                        width: size * 0.55,
                        height: size * 0.55,
                        padding: EdgeInsets.all(size * 0.13),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColor.cardLight,
                        ),
                        child: SvgPicture.asset(
                          Assets.assets.images.searchImage.path,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'ابحث عن أكلتك المفضلة',
                textAlign: TextAlign.center,
                style: StyleManager.font19Weight700,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PulseRing extends StatelessWidget {
  final Animation<double> animation;
  final double size;
  final double delay;

  const _PulseRing({
    required this.animation,
    required this.size,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final t = (animation.value + delay) % 1.0;
        final diameter = size * (0.55 + 0.45 * t);

        return Container(
          width: diameter,
          height: diameter,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColor.accentColor.withValues(alpha: 0.6 * (1 - t)),
              width: 1.5,
            ),
          ),
        );
      },
    );
  }
}