import 'package:elrasheedy_market/core/utils/app_imports.dart';

class OnBoardingViewBody extends StatefulWidget {
  const OnBoardingViewBody({super.key});

  @override
  State<OnBoardingViewBody> createState() => _OnBoardingViewBodyState();
}

class _OnBoardingViewBodyState extends State<OnBoardingViewBody> {
  int currentIndex = 0;

  late final List<PageViewModel> items = [
    PageViewModel(
      image: Assets.assets.images.onboarding1.path,
      title: StringManager.onBoardingTitle1(context),
      description: StringManager.onBoardingDescription1,
    ),
    PageViewModel(
      image: Assets.assets.images.onboarding2.path,
      title: StringManager.onBoardingTitle2(context),
      description: StringManager.onBoardingDescription2,
    ),
  ];

  bool get isLastPage => currentIndex == items.length - 1;

  void _finishOnBoarding() {
    onBoardingViewed();
    Navigator.pushReplacementNamed(context, RouteManager.login);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.width * 1.77,
              child: PageView.builder(
                itemBuilder: (context, index) =>
                    PageViewItem(pageViewModel: items[index]),
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                onPageChanged: (index) {
                  setState(() => currentIndex = index);
                },
                itemCount: items.length,
              ),
            ),
            OnBoardingPageIndicator(
              currentIndex: currentIndex,
              pageCount: items.length,
            ),
            const SizedBox(height: 30),
            if (isLastPage)
              CustomButton(
                child: Text(
                  'ابدأ الان',
                  style: StyleManager.font15Weight800
                      .copyWith(color: AppColor.white),
                ),
                onPressed: _finishOnBoarding,
              ),
          ],
        ),

        // زر تخط ثابت فوق الـ PageView ومش بيتحرك مع السحب
        Positioned(
          top: 0,
          right: 0,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 250),
            opacity: isLastPage ? 0 : 1,
            child: IgnorePointer(
              ignoring: isLastPage,
              child: OnBoardingSkipButton(onTap: _finishOnBoarding),
            ),
          ),
        ),
      ],
    );
  }
}