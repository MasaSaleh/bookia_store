import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/api_result.dart';
import '../../../../core/api/dio_factory.dart';
import '../../../../core/error/error_handler.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';

class HomeRepo {
  Future<ApiResult<List<ProductModel>>> getBestSellers() async {
    try {
      final response = await DioFactory.getDio().get(
        ApiEndpoints.products,
        queryParameters: {'sort': '-sold', 'limit': 20},
      );
      final list = (response.data['data'] as List)
          .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return Success(list);
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }

  Future<ApiResult<List<ProductModel>>> getAllProducts() async {
    try {
      final response = await DioFactory.getDio().get(
        ApiEndpoints.products,
        queryParameters: {'limit': 100},
      );
      final list = (response.data['data'] as List)
          .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return Success(list);
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }

  Future<ApiResult<List<CategoryModel>>> getCategories() async {
    try {
      final response = await DioFactory.getDio().get(ApiEndpoints.categories);
      final list = (response.data['data'] as List)
          .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return Success(list);
    } catch (e) {
      return Failure(ErrorHandler.handle(e));
    }
  }
}
