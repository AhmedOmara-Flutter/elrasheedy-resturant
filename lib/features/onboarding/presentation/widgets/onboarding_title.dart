import 'package:elrasheedy_market/core/utils/app_imports.dart';

class OnBoardingTitle extends StatelessWidget {
  final Widget title;

  const OnBoardingTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 600.w),
        child: title,
      ),
    );
  }
}