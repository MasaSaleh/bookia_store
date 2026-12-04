import 'package:dio/dio.dart';

import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/api_result.dart';
import '../../../../core/api/dio_factory.dart';
import '../../../../core/error/error_handler.dart';
import '../models/cart_model.dart';

class CartRepo {
  Dio get _dio => DioFactory.getDio();

  Future<ApiResult<CartModel>> getCart() async {
    try {
      final response = await _dio.get(ApiEndpoints.cart);
      return Success(CartModel.fromJson(response.data));
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return const Success(CartModel.empty());
      }
      return Failure(ErrorHandler.handle(e));
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }

  Future<ApiResult<String>> addToCart(String productId) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.cart,
        data: {'productId': productId},
      );
      return Success(
        response.data['message']?.toString() ?? 'Added to cart',
      );
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }

  Future<ApiResult<CartModel>> updateCount(String productId, int count) async {
    try {
      final response = await _dio.put(
        '${ApiEndpoints.cart}/$productId',
        data: {'count': count},
      );
      return Success(CartModel.fromJson(response.data));
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }

  Future<ApiResult<CartModel>> removeItem(String productId) async {
    try {
      final response = await _dio.delete('${ApiEndpoints.cart}/$productId');
      return Success(CartModel.fromJson(response.data));
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }
}
