import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../domain/entities/offer_entity.dart';
import '../../domain/repos/offer_repo.dart';
import '../../../../core/repos/product_repo/product_repo.dart';

part 'offer_state.dart';

class OfferCubit extends Cubit<OfferState> {
  OfferCubit(this._offerRepo, this._productRepo) : super(OffersInitial());
  final OfferRepo _offerRepo;
  final ProductRepo _productRepo;
  List<OfferEntity> offers = [];
  Map<String, OfferEntity> offersMap = {};
  StreamSubscription ?_offerStreamSubscription;


  void getOffers() {
    _offerStreamSubscription?.cancel(); // 👈 مهم
    emit(GetOffersLoading());

    _offerStreamSubscription = _offerRepo.getOffers().listen(
          (result) {
        result.fold(
              (failure) {
            offers = [];
            offersMap = {};
            emit(GetOffersFailure(failure.errMessage));
          },
              (data) {
            offers = data;
            offersMap = {for (var o in data) o.productId: o};

            if (data.any((o) => o.isExpired)) {
              _productRepo.deleteCollection('carts');
            }

            if (data.isEmpty) {
              emit(GetOffersEmpty());
            } else {
              emit(GetOffersSuccess(data, offersMap));
            }
          },
        );
      },
      onError: (e) {
        offers = [];
        offersMap = {};
        emit(GetOffersEmpty()); // أو Failure حسب رغبتك
      },
    );
  }
  Future<void> deleteOffer(String offerId) async {
    emit(DeleteOfferLoading());
    final result = await _offerRepo.deleteOffer(offerId);
    await result.fold(
      (failure) async {
        emit(DeleteOfferFailure(failure.errMessage));
      },
      (success) async {
        emit(DeleteOfferSuccess());
      },
    );
  }

  void resetState() {
    emit(OffersInitial());
  }

  @override
  Future<void> close() {
    _offerStreamSubscription?.cancel();
    return super.close();
  }
}
