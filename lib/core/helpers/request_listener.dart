import 'package:flutter/material.dart';

import '../cubit/request_state.dart';
import '../theme/app_colors.dart';

void showRequestError(BuildContext context, RequestState state) {
  if (state is! RequestError) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(state.message), backgroundColor: AppColors.error),
    );
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
