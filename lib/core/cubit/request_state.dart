sealed class RequestState {
  const RequestState();
}

class RequestInitial extends RequestState {
  const RequestInitial();
}

class RequestLoading extends RequestState {
  const RequestLoading();
}

class RequestSuccess extends RequestState {
  final String message;
  const RequestSuccess(this.message);
}

class RequestError extends RequestState {
  final String message;
  const RequestError(this.message);
}
