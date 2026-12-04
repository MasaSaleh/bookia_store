import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/api/api_result.dart';
import '../../home/data/models/product_model.dart';
import '../data/repo/wishlist_repo.dart';
import 'wishlist_state.dart';

class WishlistCubit extends Cubit<WishlistState> {
  WishlistCubit(this._repo) : super(const WishlistInitial());

  final WishlistRepo _repo;

  List<ProductModel> get _items {
    final current = state;
    return current is WishlistLoaded ? current.items : const [];
  }

  bool isInWishlist(String productId) =>
      _items.any((p) => p.id == productId);

  Future<void> loadWishlist() async {
    if (state is! WishlistLoaded) emit(const WishlistLoading());
    final result = await _repo.getWishlist();
    switch (result) {
      case Success(:final data):
        emit(WishlistLoaded(data));
      case Failure(:final errorMessage):
        emit(WishlistError(errorMessage));
    }
  }

  Future<String> toggle(ProductModel product) async {
    final before = List<ProductModel>.from(_items);
    final wasIn = isInWishlist(product.id);
    emit(WishlistLoaded(
      wasIn
          ? before.where((p) => p.id != product.id).toList()
          : [...before, product],
    ));
    final result = wasIn
        ? await _repo.remove(product.id)
        : await _repo.add(product.id);
    switch (result) {
      case Success(:final data):
        return data;
      case Failure(:final errorMessage):
        emit(WishlistLoaded(before));
        return errorMessage;
    }
  }

  void reset() => emit(const WishlistInitial());
}
