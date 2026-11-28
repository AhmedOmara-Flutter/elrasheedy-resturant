import 'package:elrasheedy_market/core/helper_function/custom_show_dialog.dart';
import 'package:elrasheedy_market/core/widgets/loading_page.dart';

import '../../../../core/cubit/selected_coupon_cubit/selected_coupon_cubit.dart';
import '../../../../core/utils/app_imports.dart';
import '../../../cart/presentation/view_model/cart_cubit.dart';
import '../../../coupon/presentation/view_model/coupons_cubit.dart';
import '../../../favorite/presentation/view_model/favorite_cubit.dart';
import '../view_model/profile_cubit.dart';

class ProfileSignOut extends StatelessWidget {
  const ProfileSignOut({super.key});

  void _confirmSignOut(BuildContext context) {
    CustomShowDialog.show(
      context,
      title: 'تسجيل الخروج',
      content: Text(
        'هل أنت متأكد أنك تريد تسجيل الخروج؟',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: AppColor.textSecondary,
          fontSize: 14.sp,
        ),
      ),
      color: AppColor.red,
      flag: Icons.logout,
      cancel: () => Navigator.pop(context),
      accept: () async {
        print('1 - logout started');

        context.read<FavoriteCubit>().clear();
        print('2 - favorite cleared');

        context.read<CartCubit>().clear();
        print('3 - cart cleared');

        context.read<ProfileCubit>().clear();
        print('4 - profile cleared');

        context.read<CouponsCubit>().clear();
        print('5 - coupons cleared');

        context.read<SelectedCouponCubit>().clearCoupon();
        print('6 - coupon cleared');

        await instance<AuthRepo>().signOut();
        print('7 - signed out');

        context.read<MainCubit>().currentIndex = 0;
        print('8 - index reset');

        Navigator.pushNamed(
          context,
          RouteManager.loading,
          arguments: const LoadingPageArgs(
            title: 'جاري تسجيل الخروج...',
            subTitle: 'برجاء الانتظار لحظات',
            nextRoute: RouteManager.login,
          ),
        );

        print('9 - navigation called');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final red = AppColor.red;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      child: Column(
        children: [
          // الزر
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => _confirmSignOut(context),
              borderRadius: BorderRadius.circular(30.r),
              splashColor: red.withValues(alpha: .10),
              highlightColor: red.withValues(alpha: .05),
              child: Ink(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 14.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.r),
                  gradient: LinearGradient(
                    colors: [
                      red.withValues(alpha: .10),
                      red.withValues(alpha: .04),
                    ],
                  ),
                  border: Border.all(
                    color: red.withValues(alpha: .35),
                    width: 1.2,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout_rounded, size: 20.w, color: red),
                    SizedBox(width: 10.w),
                    Text(
                      'تسجيل الخروج',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: red,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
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