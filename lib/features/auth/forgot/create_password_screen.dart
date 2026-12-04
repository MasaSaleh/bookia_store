import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/cubit/request_cubit.dart';
import '../../../core/cubit/request_state.dart';
import '../../../core/helpers/request_listener.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/widgets/app_text_button.dart';
import '../../../core/widgets/form_page.dart';
import '../../../core/widgets/password_field.dart';
import '../data/repo/auth_repo.dart';

class CreatePasswordScreen extends StatefulWidget {
  const CreatePasswordScreen({super.key, required this.email});

  final String email;

  @override
  State<CreatePasswordScreen> createState() => _CreatePasswordScreenState();
}

class _CreatePasswordScreenState extends State<CreatePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<RequestCubit>().run(
          () => AuthRepo().resetPassword(
            email: widget.email,
            newPassword: _passwordController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RequestCubit, RequestState>(
      listener: (context, state) {
        showRequestError(context, state);
        if (state is RequestSuccess) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.passwordChangedScreen,
            (route) => route.settings.name == AppRoutes.onBoardingScreen,
          );
        }
      },
      builder: (context, state) {
        return Form(
          key: _formKey,
          child: FormPage(
            title: 'Create new password',
            subtitle:
                'Your new password must be unique from those previously used.',
            bottom: const SizedBox.shrink(),
            children: [
              PasswordField(
                hintText: 'New Password',
                controller: _passwordController,
                validator: (v) => (v ?? '').length < 6
                    ? 'Password must be at least 6 characters'
                    : null,
              ),
              const SizedBox(height: 15),
              PasswordField(
                hintText: 'Confirm Password',
                controller: _confirmController,
                textInputAction: TextInputAction.done,
                validator: (v) => v != _passwordController.text
                    ? 'Passwords do not match'
                    : null,
              ),
              const SizedBox(height: 38),
              AppTextButton(
                text: 'Reset Password',
                isLoading: state is RequestLoading,
                onPressed: _submit,
              ),
            ],
          ),
        );
      },
    );
  }
}
