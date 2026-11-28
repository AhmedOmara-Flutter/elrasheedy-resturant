import '../../../../core/utils/app_imports.dart';

class ProfileGeneralSection extends StatelessWidget {
  const ProfileGeneralSection({super.key});

  void _go(BuildContext context, String route) {
    FocusManager.instance.primaryFocus?.unfocus();
    Navigator.pushNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    final accent = AppColor.accentColor;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h),

          // العنوان
          Padding(
            padding: EdgeInsetsDirectional.only(start: 4.w),
            child: Row(
              children: [
                Container(
                  width: 6.w,
                  height: 6.w,
                  decoration: BoxDecoration(
                    color: accent,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 8.w),
                Text('عام', style: StyleManager.font16Weight700),
              ],
            ),
          ),

          SizedBox(height: 12.h),

          // الكارت
          Container(
            decoration: BoxDecoration(
              color: AppColor.cardLight,
              borderRadius: BorderRadius.circular(22.r),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: .10),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: .03),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22.r),
              child: Material(
                color: Colors.transparent,
                child: Column(
                  children: [
                    _MenuTile(
                      icon: Icons.person_outline_rounded,
                      title: 'الملف الشخصي',
                      onTap: () => _go(context, RouteManager.editProfile),
                    ),
                    const _Divider(),
                    _MenuTile(
                      icon: Icons.delivery_dining_outlined,
                      title: 'طلباتي',
                      onTap: () => _go(context, RouteManager.orders),
                    ),
                    const _Divider(),
                    _MenuTile(
                      icon: Icons.favorite_border_rounded,
                      title: 'المفضلة',
                      onTap: () => _go(context, RouteManager.favorite),
                    ),
                    const _Divider(),
                    _MenuTile(
                      icon: Icons.local_offer_outlined,
                      title: 'الكوبون',
                      onTap: () => _go(context, RouteManager.coupon),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = AppColor.accentColor;

    return InkWell(
      onTap: onTap,
      splashColor: accent.withValues(alpha: .07),
      highlightColor: accent.withValues(alpha: .03),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 13.h),
        child: Row(
          children: [
            // الأيقونة
            Container(
              width: 38.w,
              height: 38.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [
                    accent.withValues(alpha: .20),
                    accent.withValues(alpha: .07),
                  ],
                ),
              ),
              child: Icon(icon, size: 19.w, color: accent),
            ),
            SizedBox(width: 14.w),

            // العنوان
            Expanded(
              child: Text(
                title,
                style: StyleManager.font16Weight700.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            // السهم
            Container(
              width: 26.w,
              height: 26.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accent.withValues(alpha: .08),
              ),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                size: 11.w,
                color: accent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(start: 68.w, end: 16.w),
      child: Divider(
        height: 1,
        thickness: 1,
        color: AppColor.divider.withValues(alpha: .3),
      ),
    );
  }
}