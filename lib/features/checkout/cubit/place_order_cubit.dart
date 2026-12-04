import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/api/api_result.dart';
import '../data/repo/order_repo.dart';
import 'place_order_state.dart';

class PlaceOrderCubit extends Cubit<PlaceOrderState> {
  PlaceOrderCubit(this._repo) : super(const PlaceOrderInitial());

  final OrderRepo _repo;

  Future<void> placeOrder({
    required String cartId,
    required String name,
    required String address,
    required String phone,
    required String city,
  }) async {
    emit(const PlaceOrderLoading());
    final result = await _repo.placeCashOrder(
      cartId: cartId,
      details: '$name - $address',
      phone: phone,
      city: city,
    );
    switch (result) {
      case Success():
        emit(const PlaceOrderSuccess());
      case Failure(:final errorMessage):
        emit(PlaceOrderError(errorMessage));
    }
  }
}
