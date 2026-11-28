import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../../../core/utils/app_imports.dart';

class CustomReviewBarSection extends StatefulWidget {
  final void Function(double) ratingUpdate;
  final double initialRate;

  const CustomReviewBarSection({
    super.key,
    required this.ratingUpdate,
    required this.initialRate,
  });

  @override
  State<CustomReviewBarSection> createState() => _CustomReviewBarSectionState();
}

class _CustomReviewBarSectionState extends State<CustomReviewBarSection> {
  late double _rate = widget.initialRate;

  String get _label {
    if (_rate >= 5) return 'ممتاز، تسلم إيدكم 😋';
    if (_rate >= 4) return 'جميل جدًا';
    if (_rate >= 3) return 'كويس';
    if (_rate >= 2) return 'مقبول';
    return 'مش عاجبني';
  }

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 18.h),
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
          child: Column(
            children: [
              Text('قيّم تجربتك معانا', style: StyleManager.font15Weight700),
              SizedBox(height: 8.h),
              RatingBar.builder(
                initialRating: widget.initialRate,
                minRating: 1,
                itemCount: 5,
                itemSize: 38.w,
                itemPadding: EdgeInsets.symmetric(horizontal: 4.w),
                unratedColor: AppColor.textSecondary.withValues(alpha: .25),
                updateOnDrag: true,
                itemBuilder: (_, __) => const Icon(
                  Icons.star_rounded,
                  color: AppColor.accentColor,
                ),
                onRatingUpdate: (r) {
                  setState(() => _rate = r);
                  widget.ratingUpdate(r);
                },
              ),
              SizedBox(height: 6.h),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                child: Text(
                  _label,
                  key: ValueKey(_label),
                  style: StyleManager.font13Weight700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}