import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/api_result.dart';
import '../../../../core/api/dio_factory.dart';
import '../../../../core/error/error_handler.dart';
import '../../../home/data/models/product_model.dart';

class WishlistRepo {
  Future<ApiResult<List<ProductModel>>> getWishlist() async {
    try {
      final response = await DioFactory.getDio().get(ApiEndpoints.wishlist);
      final list = (response.data['data'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(ProductModel.fromJson)
          .toList();
      return Success(list);
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }

  Future<ApiResult<String>> add(String productId) async {
    try {
      final response = await DioFactory.getDio().post(
        ApiEndpoints.wishlist,
        data: {'productId': productId},
      );
      return Success(
        response.data['message']?.toString() ?? 'Added to wishlist',
      );
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }

  Future<ApiResult<String>> remove(String productId) async {
    try {
      final response = await DioFactory.getDio().delete(
        '${ApiEndpoints.wishlist}/$productId',
      );
      return Success(
        response.data['message']?.toString() ?? 'Removed from wishlist',
      );
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }
}
