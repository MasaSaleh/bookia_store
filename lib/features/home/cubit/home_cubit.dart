import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/api/api_result.dart';
import '../data/models/category_model.dart';
import '../data/repo/home_repo.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repo) : super(const HomeLoading());

  final HomeRepo _repo;

  Future<void> loadHome() async {
    emit(const HomeLoading());
    final productsFuture = _repo.getBestSellers();
    final categoriesFuture = _repo.getCategories();
    final productsResult = await productsFuture;
    final categoriesResult = await categoriesFuture;

    final categories = switch (categoriesResult) {
      Success(:final data) => data,
      Failure() => <CategoryModel>[],
    };

    switch (productsResult) {
      case Success(:final data):
        emit(HomeSuccess(products: data, categories: categories));
      case Failure(:final errorMessage):
        emit(HomeError(errorMessage));
    }
  }
}
