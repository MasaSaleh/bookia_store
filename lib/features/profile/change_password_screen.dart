import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/cubit/request_cubit.dart';
import '../../core/cubit/request_state.dart';
import '../../core/helpers/request_listener.dart';
import '../../core/widgets/app_text_button.dart';
import '../../core/widgets/form_page.dart';
import '../../core/widgets/password_field.dart';
import 'data/repo/profile_repo.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<RequestCubit>().run(
          () => ProfileRepo().changePassword(
            currentPassword: _currentController.text,
            password: _newController.text,
            rePassword: _confirmController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RequestCubit, RequestState>(
      listener: (context, state) {
        showRequestError(context, state);
        if (state is RequestSuccess) {
          showMessage(context, state.message);
          Navigator.pop(context);
        }
      },
      builder: (context, state) {
        return Form(
          key: _formKey,
          child: FormPage(
            title: 'New Password',
            centerTitle: true,
            bottom: AppTextButton(
              text: 'Update Password',
              fontSize: 20,
              isLoading: state is RequestLoading,
              onPressed: _submit,
            ),
            children: [
              PasswordField(
                hintText: 'Current Password',
                controller: _currentController,
                validator: (v) =>
                    (v ?? '').isEmpty ? 'Current password is required' : null,
              ),
              const SizedBox(height: 15),
              PasswordField(
                hintText: 'New Password',
                controller: _newController,
                validator: (v) => (v ?? '').length < 6
                    ? 'Password must be at least 6 characters'
                    : null,
              ),
              const SizedBox(height: 15),
              PasswordField(
                hintText: 'Confirm password',
                controller: _confirmController,
                textInputAction: TextInputAction.done,
                validator: (v) => v != _newController.text
                    ? 'Passwords do not match'
                    : null,
              ),
            ],
          ),
        );
      },
    );
  }
}
