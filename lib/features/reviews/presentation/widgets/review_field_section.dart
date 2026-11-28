import 'dart:math' as math;
import 'package:elrasheedy_market/core/utils/app_imports.dart';

class CustomReviewFieldSection extends StatelessWidget {
  final TextEditingController controller;
  final void Function()? onSuffixPressed;
  final bool isTyped;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final AutovalidateMode? autoValidateMode;

  const CustomReviewFieldSection({
    super.key,
    required this.controller,
    this.onSuffixPressed,
    this.isTyped = false,
    this.onChanged,
    this.validator,
    this.autoValidateMode,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: Row(
          children: [
            // ===== صورة العميل =====
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColor.black.withValues(alpha: .12),
                    blurRadius: 10.r,
                    offset: Offset(0, 4.h),
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: 20.r,
                backgroundImage:
                AssetImage(Assets.assets.images.customer.path),
              ),
            ),

            SizedBox(width: 10.w),

            // ===== الحقل =====
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.cardLight,
                  borderRadius: BorderRadius.circular(22.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.black.withValues(alpha: .08),
                      blurRadius: 12.r,
                      offset: Offset(0, 5.h),
                    ),
                  ],
                ),
                child: TextSelectionTheme(
                  data: TextSelectionThemeData(
                    selectionColor:
                    AppColor.secondaryColor.withValues(alpha: .30),
                    cursorColor: AppColor.mainColor,
                    selectionHandleColor: AppColor.mainColor,
                  ),
                  child: TextFormField(
                    controller: controller,
                    onChanged: onChanged,
                    validator: validator,
                    autovalidateMode: autoValidateMode,
                    minLines: 1,
                    maxLines: 4,
                    style: StyleManager.font15Weight700.copyWith(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: 'شاركنا رأيك في الأكل...',
                      hintStyle: StyleManager.font13Weight400,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 18.w,
                        vertical: 13.h,
                      ),
                      errorMaxLines: 2,
                      errorStyle: StyleManager.font11Weight400.copyWith(
                        color: AppColor.red,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // ===== زرار الإرسال =====
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              child: isTyped
                  ? Padding(
                padding: EdgeInsetsDirectional.only(start: 8.w),
                child: GestureDetector(
                  onTap: onSuffixPressed,
                  child: Container(
                    width: 44.w,
                    height: 44.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColor.mainColor,
                      boxShadow: [
                        BoxShadow(
                          color: AppColor.mainColor
                              .withValues(alpha: .35),
                          blurRadius: 10.r,
                          offset: Offset(0, 4.h),
                        ),
                      ],
                    ),
                    child: Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationY(isRtl ? math.pi : 0),
                      child: Icon(
                        Icons.send_rounded,
                        size: 19.sp,
                        color: AppColor.white,
                      ),
                    ),
                  ),
                ),
              )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}