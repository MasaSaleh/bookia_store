import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/api/api_result.dart';
import '../data/repo/profile_repo.dart';
import 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit(this._repo) : super(const OrdersLoading());

  final ProfileRepo _repo;

  Future<void> loadOrders() async {
    emit(const OrdersLoading());
    final result = await _repo.getOrders();
    switch (result) {
      case Success(:final data):
        emit(OrdersLoaded(data));
      case Failure(:final errorMessage):
        emit(OrdersError(errorMessage));
    }
  }
}
