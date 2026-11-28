import 'package:elrasheedy_market/features/bundle_offer/presentation/widgets/skeletonizer_bundle_offer_card.dart';

import '../../../../core/utils/app_imports.dart';
import '../view_model/get_bundle_offer_cubit/get_bundle_offer_cubit.dart';
import 'bundle_offer_card.dart';

class BundleOfferList extends StatelessWidget {
  const BundleOfferList({super.key});

  static double get _listHeight => 285.h;

  Widget _buildList({
    required int itemCount,
    required Widget Function(int index) itemBuilder,
  }) {
    return SizedBox(
      height: _listHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: Constants.screenHorizontal,
        ),
        physics: const BouncingScrollPhysics(),
        itemCount: itemCount,
        separatorBuilder: (_, __) => SizedBox(width: 10.w),
        itemBuilder: (_, index) => Align(
          alignment: Alignment.topCenter,
          child: itemBuilder(index),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetBundleOfferCubit, GetBundleOfferState>(
      builder: (context, state) {
        if (state is GetBundleOfferLoading) {
          return _buildList(
            itemCount: 4,
            itemBuilder: (_) => const SkeletonizerBundleOfferCard(),
          );
        }

        if (state is GetBundleOfferFailure) {
          return SizedBox(
            height: _listHeight,
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Constants.screenHorizontal,
                ),
                child: Text(
                  state.errMessage,
                  textAlign: TextAlign.center,
                  style: StyleManager.font14Weight600.copyWith(
                    color: AppColor.red,
                  ),
                ),
              ),
            ),
          );
        }

        if (state is GetBundleOfferSuccess) {
          final bundleOffers = state.bundleOffers;
          if (bundleOffers.isEmpty) return const SizedBox.shrink();

          return _buildList(
            itemCount: bundleOffers.length,
            itemBuilder: (index) => BundleOfferCard(
              bundleOffer: bundleOffers[index],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}