import '../data/models/cart_model.dart';

sealed class CartState {
  const CartState();
}

class CartInitial extends CartState {
  const CartInitial();
}

class CartLoading extends CartState {
  const CartLoading();
}

class CartLoaded extends CartState {
  final CartModel cart;
  final String? updatingProductId;
  const CartLoaded(this.cart, {this.updatingProductId});
}

class CartError extends CartState {
  final String message;
  const CartError(this.message);
}
