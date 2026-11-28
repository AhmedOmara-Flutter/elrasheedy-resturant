import 'package:carousel_slider/carousel_slider.dart';
import 'package:elrasheedy_market/features/home/presentation/widgets/offer_carousel_item.dart';
import 'package:elrasheedy_market/features/home/presentation/widgets/skeletonizer_offer_item.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../core/utils/app_imports.dart';
import '../../../offers/presentation/view_model/offer_cubit.dart';

class OfferCarouselList extends StatefulWidget {
  const OfferCarouselList({super.key});

  @override
  State<OfferCarouselList> createState() => _OfferCarouselListState();
}

class _OfferCarouselListState extends State<OfferCarouselList> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OfferCubit, OfferState>(
      builder: (context, state) {
        // تحميل: اعرض الـ skeleton
        if (state is GetOffersLoading) {
          return _buildLoading();
        }

        // مفيش عروض أو حصل خطأ: اخفي القسم كله
        if (state is GetOffersEmpty || state is GetOffersFailure) {
          return const SizedBox.shrink();
        }

        if (state is GetOffersSuccess) {
          final offers = state.offers.where((e) => e.isActive).toList();

          // مفيش عروض مفعّلة: اخفي القسم كله
          if (offers.isEmpty) {
            return const SizedBox.shrink();
          }

          // حماية لو عدد العروض قل وcurrentIndex بقى أكبر منه
          final safeIndex = currentIndex >= offers.length ? 0 : currentIndex;

          return Column(
            children: [
              SizedBox(height: 5.h),
              CarouselSlider.builder(
                itemCount: offers.length,
                itemBuilder: (context, index, realIndex) {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: Constants.screenHorizontal - 10.w,
                    ),
                    child: OfferCarouselItem(offer: offers[index]),
                  );
                },
                options: _carouselOptions(),
              ),
              SizedBox(height: 5.h),
              AnimatedSmoothIndicator(
                activeIndex: safeIndex,
                count: offers.length,
                effect: ExpandingDotsEffect(
                  activeDotColor: AppColor.mainColor,
                  dotColor: AppColor.accentColor.withValues(alpha: 0.35),
                  dotHeight: 7.h,
                  dotWidth: 7.w,
                  spacing: 6.w,
                  expansionFactor: 3,
                  radius: 10.r,
                ),
              ),
              SizedBox(height: 12.h),
            ],
          );
        }

        // أي حالة تانية (Initial, Delete...): اخفي
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildLoading() {
    return Column(
      children: [
        SizedBox(height: 5.h),
        CarouselSlider.builder(
          itemCount: 3,
          itemBuilder: (context, index, realIndex) {
            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Constants.screenHorizontal - 10.w,
              ),
              child: SkeletonizerOfferItem(),
            );
          },
          options: _carouselOptions(),
        ),
        SizedBox(height: 5.h),
        AnimatedSmoothIndicator(
          activeIndex: currentIndex,
          count: 3,
          effect: SwapEffect(
            activeDotColor: AppColor.mainColor,
            dotColor: AppColor.backgroundDark,
            dotHeight: 8.r,
            dotWidth: 8.r,
          ),
        ),
        SizedBox(height: 12.h),
      ],
    );
  }

  CarouselOptions _carouselOptions() {
    return CarouselOptions(
      height: 230.h,
      viewportFraction: 1,
      initialPage: 0,
      autoPlay: true,
      autoPlayInterval: const Duration(seconds: 4),
      autoPlayAnimationDuration: const Duration(milliseconds: 600),
      autoPlayCurve: Curves.easeInOut,
      enlargeCenterPage: false,
      enableInfiniteScroll: true,
      padEnds: true,
      clipBehavior: Clip.none,
      scrollPhysics: const BouncingScrollPhysics(),
      onPageChanged: (index, reason) {
        if (!mounted) return;
        setState(() {
          currentIndex = index;
        });
      },
    );
  }
}
