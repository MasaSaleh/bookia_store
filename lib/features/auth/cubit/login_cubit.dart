import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/api/api_result.dart';
import '../data/repo/auth_repo.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._repo) : super(const LoginInitial());

  final AuthRepo _repo;

  Future<void> login({required String email, required String password}) async {
    emit(const LoginLoading());
    final result = await _repo.login(email: email, password: password);
    switch (result) {
      case Success(:final data):
        emit(LoginSuccess(data));
      case Failure(:final errorMessage):
        emit(LoginError(errorMessage));
    }
  }
}
