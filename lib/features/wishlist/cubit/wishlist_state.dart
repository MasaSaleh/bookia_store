import '../../home/data/models/product_model.dart';

sealed class WishlistState {
  const WishlistState();
}

class WishlistInitial extends WishlistState {
  const WishlistInitial();
}

class WishlistLoading extends WishlistState {
  const WishlistLoading();
}

class WishlistLoaded extends WishlistState {
  final List<ProductModel> items;
  const WishlistLoaded(this.items);

  bool contains(String productId) => items.any((p) => p.id == productId);
}

class WishlistError extends WishlistState {
  final String message;
  const WishlistError(this.message);
}
