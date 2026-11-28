import 'package:elrasheedy_market/core/utils/app_imports.dart';

class OnBoardingSkipButton extends StatelessWidget {
  final VoidCallback onTap;

  const OnBoardingSkipButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: GestureDetector(
        onTap: onTap,
        child: Text('تخط', style: Theme.of(context).textTheme.titleSmall),
      ),
    );
  }
}