import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/auth/cubit/login_cubit.dart';
import '../../features/auth/forgot/create_password_screen.dart';
import '../../features/auth/forgot/forgot_password_screen.dart';
import '../../features/auth/forgot/otp_screen.dart';
import '../../features/auth/forgot/password_changed_screen.dart';
import '../../features/checkout/congrats_screen.dart';
import '../../features/checkout/cubit/place_order_cubit.dart';
import '../../features/checkout/data/repo/order_repo.dart';
import '../../features/checkout/place_order_screen.dart';
import '../../features/auth/cubit/register_cubit.dart';
import '../../features/auth/data/repo/auth_repo.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/register_screen.dart';
import '../../features/home/cubit/home_cubit.dart';
import '../../features/home/data/models/product_model.dart';
import '../../features/home/data/repo/home_repo.dart';
import '../../features/main/main_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/orders/order_details_screen.dart';
import '../../features/orders/orders_screen.dart';
import '../../features/profile/change_password_screen.dart';
import '../../features/profile/cubit/orders_cubit.dart';
import '../../features/profile/data/models/order_model.dart';
import '../../features/profile/data/repo/profile_repo.dart';
import '../../features/profile/edit_profile_screen.dart';
import '../../features/profile/info_screen.dart';
import '../../features/product_details/product_details_screen.dart';
import '../../features/search/cubit/search_cubit.dart';
import '../../features/search/search_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../cubit/request_cubit.dart';
import 'app_routes.dart';

class AppRouter {
  static MaterialPageRoute _withRequest(Widget child, RouteSettings settings) {
    return MaterialPageRoute(
      settings: settings,
      builder: (_) => BlocProvider(
        create: (_) => RequestCubit(),
        child: child,
      ),
    );
  }

  static Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splashScreen:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case AppRoutes.onBoardingScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const OnBoardingScreen(),
        );
      case AppRoutes.loginScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => LoginCubit(AuthRepo()),
            child: const LoginScreen(),
          ),
        );
      case AppRoutes.registerScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => RegisterCubit(AuthRepo()),
            child: const RegisterScreen(),
          ),
        );
      case AppRoutes.homeScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => HomeCubit(HomeRepo())..loadHome(),
            child: const MainScreen(),
          ),
        );
      case AppRoutes.productDetailsScreen:
        final product = settings.arguments as ProductModel;
        return MaterialPageRoute(
          builder: (_) => ProductDetailsScreen(product: product),
        );
      case AppRoutes.searchScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => SearchCubit(HomeRepo())..loadProducts(),
            child: const SearchScreen(),
          ),
        );
      case AppRoutes.placeOrderScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => PlaceOrderCubit(OrderRepo()),
            child: const PlaceOrderScreen(),
          ),
        );
      case AppRoutes.congratsScreen:
        return MaterialPageRoute(builder: (_) => const CongratsScreen());
      case AppRoutes.ordersScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => OrdersCubit(ProfileRepo())..loadOrders(),
            child: const OrdersScreen(),
          ),
        );
      case AppRoutes.orderDetailsScreen:
        return MaterialPageRoute(
          builder: (_) =>
              OrderDetailsScreen(order: settings.arguments as OrderModel),
        );
      case AppRoutes.editProfileScreen:
        return _withRequest(const EditProfileScreen(), settings);
      case AppRoutes.changePasswordScreen:
        return _withRequest(const ChangePasswordScreen(), settings);
      case AppRoutes.infoScreen:
        return MaterialPageRoute(
          builder: (_) => InfoScreen(title: settings.arguments as String),
        );
      case AppRoutes.forgotPasswordScreen:
        return _withRequest(const ForgotPasswordScreen(), settings);
      case AppRoutes.otpScreen:
        return _withRequest(
          OtpScreen(email: settings.arguments as String),
          settings,
        );
      case AppRoutes.createPasswordScreen:
        return _withRequest(
          CreatePasswordScreen(email: settings.arguments as String),
          settings,
        );
      case AppRoutes.passwordChangedScreen:
        return MaterialPageRoute(
          builder: (_) => const PasswordChangedScreen(),
        );
      default:
        return null;
    }
  }
}
