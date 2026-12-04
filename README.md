# Bookia Store 📚

A Flutter e-commerce app built during the **Mastering Flutter** course (from lecture 22), following the Bookia Store design on Figma and connected to the [Route E-commerce API](https://ecommerce.routemisr.com).

## Features

- Splash, Welcome, Login and Register
- Saved login (stays signed in after restart)
- Forgot password with email code (OTP), new password
- Home with category slider and best sellers
- Product details
- Wishlist
- Search
- Cart: add, change quantity, remove, total
- Checkout with cash on delivery
- My Orders and order details
- Profile: edit profile, change password, FAQ, contact, privacy, logout
- Light and Dark theme, switched from Profile and saved across restarts

## Tech

| Area | Used |
|---|---|
| State management | Cubit (`flutter_bloc`) + `BlocObserver` |
| Networking | `dio` with a singleton `DioFactory`, `pretty_dio_logger` |
| Results & errors | sealed `ApiResult` (`Success` / `Failure`) + central `ErrorHandler` |
| Navigation | named routes with `AppRoutes` + `AppRouter` |
| Storage | `shared_preferences` |
| Theming | `ThemeData` light/dark + `AppPalette` `ThemeExtension`, `ThemeCubit` |
| Fonts | `google_fonts` (DM Serif Display, Nunito Sans) |

## Structure

```
lib/
├── core/        api, error, cubit, helpers, routing, theme, widgets
├── features/    auth, home, product_details, cart, wishlist, search,
│                checkout, orders, profile, main, onboarding, splash
└── main.dart
```

## Run

```bash
flutter pub get
flutter run
```
