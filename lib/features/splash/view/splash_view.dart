import 'package:elrasheedy_market/core/widgets/restaurant_background.dart';
import 'package:flutter/services.dart';
import 'package:elrasheedy_market/core/utils/app_imports.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  Widget build(BuildContext context) {
    return RestaurantBackground(
      child: Scaffold(
        backgroundColor: AppColor.transparent,
        body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.dark,
          child: SplashViewBody(),
        ),
      ),
    );
  }
}
