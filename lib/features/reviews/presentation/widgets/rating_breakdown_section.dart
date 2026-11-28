import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:elrasheedy_market/features/reviews/presentation/widgets/rating_bar_item.dart';
import '../../../../core/utils/app_imports.dart';
import '../view_model/get_review_cubit/get_review_cubit.dart';

class RatingBreakdownSection extends StatelessWidget {
  const RatingBreakdownSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GetReviewCubit>();
    final avg = double.tryParse(cubit.averageRating.toString()) ?? 0;

    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===== العنوان =====
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 6.h),
            child: Row(
              children: [
                Icon(Icons.restaurant_rounded,
                    size: 18.sp, color: AppColor.mainColor),
                SizedBox(width: 6.w),
                Text(
                  'آراء زبايننا',
                  style: StyleManager.font16Weight700,
                ),
                const Spacer(),
                Text(
                  '${cubit.reviews.length} مراجعة',
                  style: StyleManager.font12Weight500,
                ),
              ],
            ),
          ),

          SizedBox(height: 12.h),

          // ===== الكارت =====
          Container(
            margin: EdgeInsets.fromLTRB(10.w, 0.h, 10 .w, 0.h),

            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: AppColor.cardLight,
              borderRadius: BorderRadius.circular(24.r),
              boxShadow: [
                BoxShadow(
                  color: AppColor.black.withValues(alpha: .08),
                  blurRadius: 16.r,
                  offset: Offset(0, 7.h),
                ),
              ],
            ),
            child: Row(
              children: [
                // ===== الرقم الكبير =====
                SizedBox(
                  width: 112.w,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        cubit.averageRating.toString(),
                        style: StyleManager.font48Weight900.copyWith(
                          color: AppColor.mainColor,
                          height: 1.1,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      RatingBarIndicator(
                        rating: avg,
                        itemCount: 5,
                        itemSize: 16.sp,
                        unratedColor:
                        AppColor.textSecondary.withValues(alpha: .25),
                        itemBuilder: (_, __) => const Icon(
                          Icons.star_rounded,
                          color: AppColor.accentColor,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: AppColor.mainColor.withValues(alpha: .12),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.favorite_rounded,
                                size: 12.sp, color: AppColor.mainColor),
                            SizedBox(width: 4.w),
                            Text(
                              '${cubit.recommendedPercentage}% يرشحونه',
                              style: StyleManager.font11Weight400.copyWith(
                                color: AppColor.mainColor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 18.w),

                // ===== التوزيع =====
                Expanded(
                  child: Column(
                    children: [
                      RatingBarItem(star: 5, value: cubit.getPercentage(5)),
                      RatingBarItem(star: 4, value: cubit.getPercentage(4)),
                      RatingBarItem(star: 3, value: cubit.getPercentage(3)),
                      RatingBarItem(star: 2, value: cubit.getPercentage(2)),
                      RatingBarItem(star: 1, value: cubit.getPercentage(1)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}