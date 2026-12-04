import '../../home/data/models/product_model.dart';

sealed class SearchState {
  const SearchState();
}

class SearchLoading extends SearchState {
  const SearchLoading();
}

class SearchLoaded extends SearchState {
  final List<ProductModel> results;
  final String query;
  const SearchLoaded({required this.results, required this.query});
}

class SearchError extends SearchState {
  final String message;
  const SearchError(this.message);
}
