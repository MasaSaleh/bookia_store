import 'package:flutter_bloc/flutter_bloc.dart';

import '../api/api_result.dart';
import 'request_state.dart';

class RequestCubit extends Cubit<RequestState> {
  RequestCubit() : super(const RequestInitial());

  Future<void> run(Future<ApiResult<String>> Function() request) async {
    emit(const RequestLoading());
    final result = await request();
    switch (result) {
      case Success(:final data):
        emit(RequestSuccess(data));
      case Failure(:final errorMessage):
        emit(RequestError(errorMessage));
    }
  }
}
