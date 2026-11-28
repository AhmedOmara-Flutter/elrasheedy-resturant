import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../domain/repos/category_repo.dart';
import '../../domain/entities/category_entity.dart';

part 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final CategoryRepo _categoryRepo;

  StreamSubscription<List<CategoryEntity>>? _categoriesSubscription;

  CategoryCubit(this._categoryRepo) : super(CategoryInitial());

  List<CategoryEntity> categories = [];

  void getCategories() {
    print('🚀 CategoryCubit.getCategories() تم استدعاؤها');

    if (isClosed) return;

    _categoriesSubscription?.cancel();
    emit(CategoryGetLoading());

    _categoriesSubscription = _categoryRepo.getCategoriesStream().listen(
          (data) {
        if (isClosed) return;
        categories = data;
        emit(CategoryGetSuccess(categories: data));
      },
      onError: (error) {
        if (isClosed) return;
        categories = [];
        emit(CategoryGetError(message: error.toString()));
      },
    );
  }

  @override
  Future<void> close() async {
    await _categoriesSubscription?.cancel();
    _categoriesSubscription = null;
    return super.close();
  }
}