import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../domain/entities/bundle_offer_entity.dart';
import '../../../domain/repos/bundle_offer_repo.dart';

part 'get_bundle_offer_state.dart';

class GetBundleOfferCubit extends Cubit<GetBundleOfferState> {
  GetBundleOfferCubit(this._bundleOfferRepo) : super(GetBundleOfferInitial());

  final BundleOfferRepo _bundleOfferRepo;

  List<BundleOfferEntity> bundleOffers = [];
  StreamSubscription? _subscription;

  void getBundleOffers() {
    if (isClosed) return;

    _subscription?.cancel();
    emit(GetBundleOfferLoading());

    _subscription = _bundleOfferRepo.getBundleOffers().listen(
          (result) {
        if (isClosed) return;
        result.fold(
              (failure) {
            bundleOffers = [];
            emit(GetBundleOfferFailure(failure.errMessage));
          },
              (offers) {
            final sortedOffers = [...offers]
              ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

            bundleOffers = sortedOffers;
            emit(GetBundleOfferSuccess(sortedOffers));
          },
        );
      },
      onError: (e) {
        if (isClosed) return;
        bundleOffers = [];
        emit(GetBundleOfferFailure(e.toString()));
      },
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}