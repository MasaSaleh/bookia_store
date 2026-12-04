import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/api/dio_factory.dart';
import 'core/helpers/bloc_observer.dart';
import 'core/helpers/cache_helper.dart';
import 'core/routing/app_router.dart';
import 'core/routing/app_routes.dart';
import 'core/theme/app_colors.dart';
import 'features/cart/cubit/cart_cubit.dart';
import 'features/cart/data/repo/cart_repo.dart';
import 'features/wishlist/cubit/wishlist_cubit.dart';
import 'features/wishlist/data/repo/wishlist_repo.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  await CacheHelper.init();
  DioFactory.getDio();
  if (CacheHelper.isLoggedIn) {
    DioFactory.setToken(CacheHelper.token!);
  }
  runApp(const BookiaApp());
}

class BookiaApp extends StatelessWidget {
  const BookiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CartCubit(CartRepo())),
        BlocProvider(create: (_) => WishlistCubit(WishlistRepo())),
      ],
      child: MaterialApp(
        title: 'Bookia',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
          scaffoldBackgroundColor: AppColors.background,
          textTheme: GoogleFonts.dmSerifDisplayTextTheme(),
        ),
        initialRoute: AppRoutes.splashScreen,
        onGenerateRoute: AppRouter.generateRoute,
      ),
    );
  }
}
