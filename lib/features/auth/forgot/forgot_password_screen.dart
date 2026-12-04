import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/cubit/request_cubit.dart';
import '../../../core/cubit/request_state.dart';
import '../../../core/helpers/request_listener.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/widgets/app_text_button.dart';
import '../../../core/widgets/app_text_form_field.dart';
import '../../../core/widgets/form_page.dart';
import '../data/repo/auth_repo.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<RequestCubit>().run(
          () => AuthRepo().forgotPassword(_emailController.text.trim()),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RequestCubit, RequestState>(
      listener: (context, state) {
        showRequestError(context, state);
        if (state is RequestSuccess) {
          showMessage(context, state.message);
          Navigator.pushNamed(
            context,
            AppRoutes.otpScreen,
            arguments: _emailController.text.trim(),
          );
        }
      },
      builder: (context, state) {
        return Form(
          key: _formKey,
          child: FormPage(
            title: 'Forgot Password?',
            subtitle:
                "Don't worry! It occurs. Please enter the email address linked with your account.",
            bottom: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Remember Password? ',
                  style: TextStyle(fontSize: 14, color: context.palette.text),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
            children: [
              AppTextFormField(
                hintText: 'Enter your email',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                validator: (v) =>
                    (v ?? '').contains('@') ? null : 'Enter a valid email',
              ),
              const SizedBox(height: 38),
              AppTextButton(
                text: 'Send Code',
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
