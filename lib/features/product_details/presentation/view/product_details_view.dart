import 'package:elrasheedy_market/core/widgets/restaurant_background.dart';
import 'package:flutter/services.dart';
import 'package:elrasheedy_market/features/product_details/presentation/widgets/product_details_view_body.dart';
import '../../../../core/utils/app_imports.dart';

class ProductDetailsView extends StatelessWidget {
  final String productId;

  const ProductDetailsView({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: RestaurantBackground(
        child: Scaffold(
          backgroundColor: AppColor.transparent,
          body: ProductDetailsViewBody(productId: productId),),
      ),
    );
  }
}
