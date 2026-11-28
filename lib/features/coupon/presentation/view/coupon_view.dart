import '../../../../core/utils/app_imports.dart';
import '../../../../core/widgets/restaurant_background.dart';
import '../widgets/coupon_view_body.dart';

class CouponView extends StatelessWidget {
  const CouponView({super.key});

  @override
  Widget build(BuildContext context) {
    return RestaurantBackground(
      child: Scaffold(
        body: CouponViewBody(),
      ),
    );
  }
}
