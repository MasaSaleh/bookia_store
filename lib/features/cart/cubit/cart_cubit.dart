import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/api/api_result.dart';
import '../data/models/cart_model.dart';
import '../data/repo/cart_repo.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit(this._repo) : super(const CartInitial());

  final CartRepo _repo;

  CartModel? get _currentCart {
    final current = state;
    return current is CartLoaded ? current.cart : null;
  }

  Future<void> loadCart() async {
    if (_currentCart == null) emit(const CartLoading());
    final result = await _repo.getCart();
    switch (result) {
      case Success(:final data):
        emit(CartLoaded(data));
      case Failure(:final errorMessage):
        emit(CartError(errorMessage));
    }
  }

  Future<String> addToCart(String productId) async {
    final result = await _repo.addToCart(productId);
    switch (result) {
      case Success(:final data):
        loadCart();
        return data;
      case Failure(:final errorMessage):
        return errorMessage;
    }
  }

  Future<String?> updateCount(String productId, int count) async {
    final cart = _currentCart;
    if (cart == null) return null;
    if (count < 1) return removeItem(productId);
    emit(CartLoaded(cart, updatingProductId: productId));
    final result = await _repo.updateCount(productId, count);
    switch (result) {
      case Success(:final data):
        emit(CartLoaded(data));
        return null;
      case Failure(:final errorMessage):
        emit(CartLoaded(cart));
        return errorMessage;
    }
  }

  Future<String?> removeItem(String productId) async {
    final cart = _currentCart;
    if (cart == null) return null;
    emit(CartLoaded(cart, updatingProductId: productId));
    final result = await _repo.removeItem(productId);
    switch (result) {
      case Success(:final data):
        emit(CartLoaded(data));
        return null;
      case Failure(:final errorMessage):
        emit(CartLoaded(cart));
        return errorMessage;
    }
  }

  void reset() => emit(const CartInitial());
}
