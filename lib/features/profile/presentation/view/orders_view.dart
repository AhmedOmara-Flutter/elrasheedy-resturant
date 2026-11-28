import 'package:elrasheedy_market/features/profile/presentation/widgets/orders_view_body.dart';
import '../../../../core/utils/app_imports.dart';
import '../../../../core/widgets/restaurant_background.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return RestaurantBackground(child: Scaffold(body: OrdersViewBody()));
  }
}
