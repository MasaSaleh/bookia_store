import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/api/api_result.dart';
import '../data/repo/auth_repo.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._repo) : super(const RegisterInitial());

  final AuthRepo _repo;

  Future<void> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String rePassword,
  }) async {
    emit(const RegisterLoading());
    final result = await _repo.register(
      name: name,
      email: email,
      phone: phone,
      password: password,
      rePassword: rePassword,
    );
    switch (result) {
      case Success(:final data):
        emit(RegisterSuccess(data));
      case Failure(:final errorMessage):
        emit(RegisterError(errorMessage));
    }
  }
}
