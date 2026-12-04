import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/api_result.dart';
import '../../../../core/api/dio_factory.dart';
import '../../../../core/error/error_handler.dart';
import '../../../../core/helpers/cache_helper.dart';
import '../models/auth_response.dart';

class AuthRepo {
  Future<ApiResult<AuthResponse>> login({
    required String email,
    required String password,
  }) async {
    return _auth(
      ApiEndpoints.login,
      {'email': email, 'password': password},
    );
  }

  Future<ApiResult<AuthResponse>> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String rePassword,
  }) async {
    return _auth(
      ApiEndpoints.register,
      {
        'name': name,
        'email': email,
        'phone': phone,
        'password': password,
        'rePassword': rePassword,
      },
    );
  }

  Future<ApiResult<String>> forgotPassword(String email) async {
    try {
      final response = await DioFactory.getDio().post(
        ApiEndpoints.forgotPassword,
        data: {'email': email},
      );
      return Success(
        response.data['message']?.toString() ?? 'Code sent to your email',
      );
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }

  Future<ApiResult<String>> verifyResetCode(String code) async {
    try {
      await DioFactory.getDio().post(
        ApiEndpoints.verifyResetCode,
        data: {'resetCode': code},
      );
      return const Success('Code verified');
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }

  Future<ApiResult<String>> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    try {
      await DioFactory.getDio().put(
        ApiEndpoints.resetPassword,
        data: {'email': email, 'newPassword': newPassword},
      );
      return const Success('Password changed');
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }

  Future<void> logout() async {
    DioFactory.removeToken();
    await CacheHelper.clearUser();
  }

  Future<ApiResult<AuthResponse>> _auth(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await DioFactory.getDio().post(endpoint, data: body);
      final result = AuthResponse.fromJson(response.data);
      DioFactory.setToken(result.token);
      await CacheHelper.saveUser(
        token: result.token,
        name: result.user.name,
        email: result.user.email,
      );
      return Success(result);
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }
}
