sealed class PlaceOrderState {
  const PlaceOrderState();
}

class PlaceOrderInitial extends PlaceOrderState {
  const PlaceOrderInitial();
}

class PlaceOrderLoading extends PlaceOrderState {
  const PlaceOrderLoading();
}

class PlaceOrderSuccess extends PlaceOrderState {
  const PlaceOrderSuccess();
}

class PlaceOrderError extends PlaceOrderState {
  final String message;
  const PlaceOrderError(this.message);
}
