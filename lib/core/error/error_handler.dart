import 'package:dio/dio.dart';

class ErrorHandler {
  static String handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          return 'انتهى وقت الاتصال، حاول مرة أخرى';
        case DioExceptionType.sendTimeout:
          return 'استغرق إرسال البيانات وقتاً طويلاً';
        case DioExceptionType.receiveTimeout:
          return 'السيرفر تأخر في الرد';
        case DioExceptionType.connectionError:
          return 'لا يوجد اتصال بالإنترنت';
        case DioExceptionType.cancel:
          return 'تم إلغاء الطلب';
        case DioExceptionType.badResponse:
          return _fromResponse(error.response);
        default:
          return 'حدث خطأ غير متوقع في الشبكة';
      }
    }
    return error.toString();
  }

  static String _fromResponse(Response? response) {
    final data = response?.data;
    if (data is Map) {
      final errors = data['errors'];
      if (errors is Map && errors['msg'] != null) {
        return errors['msg'].toString();
      }
      if (errors is Map && errors.isNotEmpty) {
        final first = errors.values.first;
        if (first is List && first.isNotEmpty) {
          return first.first.toString().trim();
        }
      }
      if (data['message'] != null && data['message'] != 'fail') {
        return data['message'].toString();
      }
    }
    switch (response?.statusCode) {
      case 400:
        return 'الطلب غير صحيح';
      case 401:
        return 'غير مصرح لك بالدخول';
      case 404:
        return 'الرابط غير موجود';
      case 422:
        return 'البيانات المدخلة غير صحيحة';
      case 500:
        return 'يوجد مشكلة في السيرفر';
      default:
        return 'حدث خطأ غير متوقع';
    }
  }
}
