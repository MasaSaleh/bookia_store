import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/api_result.dart';
import '../../../../core/api/dio_factory.dart';
import '../../../../core/error/error_handler.dart';

class OrderRepo {
  Future<ApiResult<void>> placeCashOrder({
    required String cartId,
    required String details,
    required String phone,
    required String city,
  }) async {
    try {
      await DioFactory.getDio().post(
        '${ApiEndpoints.orders}/$cartId',
        data: {
          'shippingAddress': {
            'details': details,
            'phone': phone,
            'city': city,
          },
        },
      );
      return const Success(null);
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }
}
