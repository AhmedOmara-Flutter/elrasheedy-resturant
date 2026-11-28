import '../../../../core/entities/order_entity.dart';
import '../../../../core/utils/app_imports.dart';
import '../../../../core/widgets/restaurant_background.dart';
import '../widgets/order_tracking_view_body.dart';

class OrderTrackingView extends StatelessWidget {
  final OrderEntity orderEntity;

  const OrderTrackingView({super.key, required this.orderEntity});

  @override
  Widget build(BuildContext context) {
    return RestaurantBackground(
      child: Scaffold(
        backgroundColor: AppColor.transparent,
        body: OrderTrackingViewBody(orderEntity: orderEntity),
      ),
    );
  }
}
