import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/utils/app_imports.dart';
class CategoryData {
  final String name;
  final IconData icon; // بتظهر بس لو الصورة ماحمّلتش
  final String image;

  const CategoryData(this.name, this.icon, this.image);
}

const LinearGradient _gold = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [AppColor.goldLight, AppColor.accentColor],
);

/// كارت القسم: صورة قوس بإطار ذهبي + شرطة صغيرة + الاسم (سطرين كحد أقصى)
class CategoryItem extends StatefulWidget {
  final CategoryData data;
  final VoidCallback onTap;

  const CategoryItem({super.key, required this.data, required this.onTap});

  @override
  State<CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CategoryItem> {
  bool _pressed = false;

  void _setPressed(bool v) {
    if (_pressed == v) return;
    setState(() => _pressed = v);
  }

  @override
  Widget build(BuildContext context) {
    final double width = 118.w;
    final double pad = 6.r;
    final double innerWidth = width - pad * 2;
    final double nameHeight = 14.sp * 1.25 * 2; // مساحة ثابتة بسطرين

    // نفس شكل القوس للصورة وللإطار اللي حواليها
    final BorderRadius archRadius = BorderRadius.only(
      topLeft: Radius.circular(innerWidth / 2),
      topRight: Radius.circular(innerWidth / 2),
      bottomLeft: Radius.circular(16.r),
      bottomRight: Radius.circular(16.r),
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) => _setPressed(false),
      onTapCancel: () => _setPressed(false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? .95 : 1,
        duration: const Duration(milliseconds: 120),
        child: Container(
          width: width,
          padding: EdgeInsets.all(pad),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(innerWidth / 2 + pad),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColor.white, AppColor.cardLight],
            ),
            border: Border.all(
              color: AppColor.divider.withValues(alpha: .25),
              width: 1.2,
            ),
          ),
          child: Column(
            children: [
              // ===== الصورة (قوس) =====
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: archRadius,
                    border: Border.all(
                      color: AppColor.accentColor.withValues(alpha: .7),
                      width: 1.4,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: archRadius,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        _CategoryImage(
                          image: widget.data.image,
                          icon: widget.data.icon,
                          width: innerWidth,
                        ),
                        // تدرّج خفيف من تحت يدّي عمق للصورة
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              stops: const [0.6, 1],
                              colors: [
                                AppColor.black.withValues(alpha: 0),
                                AppColor.black.withValues(alpha: .22),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 9.h),

              // ===== شرطة ذهبية صغيرة =====
              Container(
                width: 22.w,
                height: 3.h,
                decoration: BoxDecoration(
                  gradient: _gold,
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),

              SizedBox(height: 7.h),

              // ===== الاسم (مساحة ثابتة بسطرين) =====
              SizedBox(
                height: nameHeight,
                width: double.infinity,
                child: Center(
                  child: Text(
                    widget.data.name,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: StyleManager.font14Weight600.copyWith(
                      color: AppColor.textPrimary,
                      height: 1.2,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 6.h),
            ],
          ),
        ),
      ),
    );
  }
}

/// بيقبل رابط (http) أو ملف محلي من الـ assets
class _CategoryImage extends StatelessWidget {
  final String image;
  final IconData icon;
  final double width;

  const _CategoryImage({
    required this.image,
    required this.icon,
    required this.width,
  });

  Widget _fallback() => Container(
    color: AppColor.backgroundDark,
    alignment: Alignment.center,
    child: Icon(icon, size: 36.sp, color: AppColor.secondaryColor),
  );

  @override
  Widget build(BuildContext context) {
    // قسم من غير صورة: اعرض الأيقونة على طول
    if (image.isEmpty) return _fallback();

    if (!image.startsWith('http')) {
      return Image.asset(
        image,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _fallback(),
      );
    }

    final int cacheWidth =
    (width * MediaQuery.devicePixelRatioOf(context)).round();

    return CachedNetworkImage(
      imageUrl: image,
      fit: BoxFit.cover,
      memCacheWidth: cacheWidth,
      fadeInDuration: const Duration(milliseconds: 250),
      placeholder: (_, __) => Container(
        color: AppColor.backgroundDark,
        alignment: Alignment.center,
        child: SizedBox(
          width: 20.r,
          height: 20.r,
          child: const CircularProgressIndicator(
            color: AppColor.accentColor,
            strokeWidth: 2,
          ),
        ),
      ),
      errorWidget: (_, __, ___) => _fallback(),
    );
  }
}