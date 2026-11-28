import '../../../../core/utils/app_imports.dart';

class RatingBarItem extends StatelessWidget {
  final int star;
  final double value;

  const RatingBarItem({
    super.key,
    required this.star,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        textDirection: TextDirection.ltr,
        children: [
          SizedBox(
            width: 12.w,
            child: Text(
              '$star',
              style: StyleManager.font12Weight500.copyWith(
                color: AppColor.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Icon(Icons.star_rounded, size: 13.sp, color: AppColor.accentColor),
          SizedBox(width: 8.w),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: LinearProgressIndicator(
                value: value.clamp(0.0, 1.0),
                minHeight: 7.h,
                backgroundColor:
                AppColor.textSecondary.withValues(alpha: .18),
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppColor.accentColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}