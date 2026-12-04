import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/api/api_result.dart';
import '../../home/data/models/product_model.dart';
import '../../home/data/repo/home_repo.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this._repo) : super(const SearchLoading());

  final HomeRepo _repo;
  List<ProductModel> _all = [];
  String _query = '';

  Future<void> loadProducts() async {
    emit(const SearchLoading());
    final result = await _repo.getAllProducts();
    switch (result) {
      case Success(:final data):
        _all = data;
        search(_query);
      case Failure(:final errorMessage):
        emit(SearchError(errorMessage));
    }
  }

  void search(String query) {
    _query = query.trim().toLowerCase();
    final results = _query.isEmpty
        ? _all
        : _all
            .where(
              (p) =>
                  p.title.toLowerCase().contains(_query) ||
                  p.categoryName.toLowerCase().contains(_query),
            )
            .toList();
    emit(SearchLoaded(results: results, query: _query));
  }
}
