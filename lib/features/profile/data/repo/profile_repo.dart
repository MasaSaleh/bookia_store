import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/api_result.dart';
import '../../../../core/api/dio_factory.dart';
import '../../../../core/error/error_handler.dart';
import '../../../../core/helpers/cache_helper.dart';
import '../models/order_model.dart';

class ProfileRepo {
  Future<String> _userId() async {
    final cached = CacheHelper.userId;
    if (cached != null && cached.isNotEmpty) return cached;
    final response = await DioFactory.getDio().get(ApiEndpoints.verifyToken);
    final id = response.data['decoded']['id'].toString();
    await CacheHelper.saveUserId(id);
    return id;
  }

  Future<ApiResult<List<OrderModel>>> getOrders() async {
    try {
      final id = await _userId();
      final response = await DioFactory.getDio().get(
        '${ApiEndpoints.userOrders}/$id',
      );
      final data = response.data;
      final list = (data is List ? data : (data['data'] as List? ?? []))
          .whereType<Map<String, dynamic>>()
          .map(OrderModel.fromJson)
          .toList();
      list.sort(
        (a, b) => (b.createdAt ?? DateTime(2000))
            .compareTo(a.createdAt ?? DateTime(2000)),
      );
      return Success(list);
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }

  Future<ApiResult<String>> updateProfile({
    required String name,
    required String email,
    required String phone,
  }) async {
    try {
      final body = <String, dynamic>{'name': name, 'phone': phone};
      if (email != CacheHelper.userEmail) body['email'] = email;
      await DioFactory.getDio().put(ApiEndpoints.updateMe, data: body);
      await CacheHelper.updateProfile(name: name, email: email);
      return const Success('Profile updated successfully');
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }

  Future<ApiResult<String>> changePassword({
    required String currentPassword,
    required String password,
    required String rePassword,
  }) async {
    try {
      final response = await DioFactory.getDio().put(
        ApiEndpoints.changePassword,
        data: {
          'currentPassword': currentPassword,
          'password': password,
          'rePassword': rePassword,
        },
      );
      final token = response.data['token']?.toString();
      if (token != null && token.isNotEmpty) {
        DioFactory.setToken(token);
        await CacheHelper.saveToken(token);
      }
      return const Success('Password updated successfully');
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }
}
