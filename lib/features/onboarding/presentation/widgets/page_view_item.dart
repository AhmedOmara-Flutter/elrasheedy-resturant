import 'package:elrasheedy_market/core/utils/app_imports.dart';

class PageViewItem extends StatelessWidget {
  final PageViewModel pageViewModel;

  const PageViewItem({super.key, required this.pageViewModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        OnBoardingImage(image: pageViewModel.image),
        const SizedBox(height: 200),
        OnBoardingContent(pageViewModel: pageViewModel),
      ],
    );
  }
}