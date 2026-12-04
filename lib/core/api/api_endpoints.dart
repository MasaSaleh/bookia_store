class ApiEndpoints {
  static const String baseUrl = 'https://ecommerce.routemisr.com/api/v1/';

  static const String register = 'auth/signup';
  static const String login = 'auth/signin';
  static const String forgotPassword = 'auth/forgotPasswords';
  static const String verifyResetCode = 'auth/verifyResetCode';
  static const String resetPassword = 'auth/resetPassword';
  static const String products = 'products';
  static const String categories = 'categories';
  static const String brands = 'brands';
  static const String cart = 'cart';
  static const String wishlist = 'wishlist';
  static const String orders = 'orders';
  static const String verifyToken = 'auth/verifyToken';
  static const String userOrders = 'orders/user';
  static const String updateMe = 'users/updateMe/';
  static const String changePassword = 'users/changeMyPassword';
}
