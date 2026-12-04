import '../data/models/category_model.dart';
import '../data/models/product_model.dart';

sealed class HomeState {
  const HomeState();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeSuccess extends HomeState {
  final List<ProductModel> products;
  final List<CategoryModel> categories;
  const HomeSuccess({required this.products, required this.categories});
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);
}
