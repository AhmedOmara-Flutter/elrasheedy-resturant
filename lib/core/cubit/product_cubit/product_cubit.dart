import 'dart:async';

import 'package:elrasheedy_market/core/entities/product_entity.dart';
import 'package:elrasheedy_market/core/repos/product_repo/product_repo.dart';

import '../../../../core/utils/app_imports.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this._productRepo) : super(ProductInitialState());
  final ProductRepo _productRepo;
  List<ProductEntity> filteredProducts = [];
  List<ProductEntity> allProducts = [];
  StreamSubscription? _productsSubscription;

  void getProducts() {
    print('🚀 ProductCubit.getProducts() تم استدعاؤها');

    if (isClosed) return;

    _productsSubscription?.cancel();
    emit(GetProductsLoadingState());

    
    _productsSubscription = _productRepo.getProducts().listen(
          (result) {
        if (isClosed) return;
        result.fold(
              (failure) {
            allProducts = [];
            filteredProducts = [];
            emit(GetProductsErrorState(errMessage: failure.errMessage));
          },
              (data) {
            allProducts = data;
            filteredProducts = data;
            emit(GetProductsSuccessState(products: data));
          },
        );
      },
      onError: (e) {
        if (isClosed) return;
        allProducts = [];
        filteredProducts = [];
        emit(GetProductsErrorState(errMessage: e.toString()));
      },
    );
  }

  ProductEntity? getProductById(String id) {
    for (final p in allProducts) {
      if (p.id == id) return p;
    }
    return null;
  }

  Future<void> increaseSellingCount(String productId) async {
    final data = await _productRepo.increaseSellingCount(productId);
    if (isClosed) return;
    data.fold((failure) {
      emit(IncreaseSellingCountErrorState(errMessage: failure.errMessage));
    }, (_) {});
  }

  void filterProducts(
      String category, {
        String? size,
      }) {
    final result = allProducts.where((product) {
      final categoryMatch = product.category == category;

      if (size == null) {
        return categoryMatch;
      }

      return categoryMatch && product.size == size;
    }).toList();

    filteredProducts = result;

    if (result.isEmpty) {
      emit(GetFilteredProductsEmpty());
    } else {
      emit(GetFilteredProductsSuccess(filterProducts: result));
    }
  }

  void searchProducts(String value) {
    if (value.isEmpty) {
      filteredProducts = allProducts;
      emit(GetProductsSuccessState(products: allProducts));
      return;
    }

    final result = allProducts.where((product) {
      return product.name.toLowerCase().contains(value.toLowerCase());
    }).toList();

    filteredProducts = result;

    if (result.isEmpty) {
      emit(GetFilteredProductsEmpty());
    } else {
      emit(GetProductsSuccessState(products: result));
    }
  }

  Future<void> deleteCartCollectionForUser() async {
    emit(DeleteCartLoadingState());

    try {
      await _productRepo.deleteCollection('carts');

      if (isClosed) return;
      emit(DeleteCartSuccessState());
    } catch (e) {
      if (isClosed) return;
      emit(DeleteCartErrorState(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _productsSubscription?.cancel();
    return super.close();
  }
}