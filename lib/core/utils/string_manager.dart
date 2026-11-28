import 'package:elrasheedy_market/core/utils/app_imports.dart';

class StringManager {
  // عنوان بلونين، Text.rich بينزل سطر تلقائي لو الشاشة صغيرة
  static Widget _twoToneTitle(String first, String second) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: first,
            style: StyleManager.font28Weight700.copyWith(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
          TextSpan(
            text: second,
            style: StyleManager.font28Weight700.copyWith(
              color: AppColor.accentColor,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }

  static Widget onBoardingTitle1(BuildContext context) =>
      _twoToneTitle('صواني مشويات.. ', 'على أصولها');

  static Widget onBoardingTitle2(BuildContext context) =>
      _twoToneTitle('وجبتك المفضلة.. ', 'جاهزة');

  // شلت الـ \n عشان النص ينزل طبيعي حسب عرض الشاشة
  static const onBoardingDescription1 =
      'تشكيلة من الكفتة والفراخ والحواوشي، '
      'متجمعة في صينية واحدة بطعم المشويات الأصيل، '
      'ولمّة حلوة تستاهل تتجمعوا عليها.';

  static const onBoardingDescription2 =
      'استمتع بأشهى وجبات الكفتة والمشويات، '
      'متبلة ومتجهزة بعناية وعلى الفحم، '
      'واختار وجبتك وخلي الطعم يحكي عن نفسه.';
}