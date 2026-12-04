import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/cubit/request_cubit.dart';
import '../../core/cubit/request_state.dart';
import '../../core/helpers/cache_helper.dart';
import '../../core/helpers/request_listener.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_text_button.dart';
import '../../core/widgets/app_text_form_field.dart';
import '../../core/widgets/form_page.dart';
import 'data/repo/profile_repo.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: CacheHelper.userName);
  final _emailController = TextEditingController(text: CacheHelper.userEmail);
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<RequestCubit>().run(
          () => ProfileRepo().updateProfile(
            name: _nameController.text.trim(),
            email: _emailController.text.trim(),
            phone: _phoneController.text.trim(),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final name = _nameController.text;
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
            title: 'Edit Profile',
            centerTitle: true,
            bottom: AppTextButton(
              text: 'Update Profile',
              fontSize: 20,
              isLoading: state is RequestLoading,
              onPressed: _submit,
            ),
            children: [
              CircleAvatar(
                radius: 60,
                backgroundColor: const Color(0xFFD9D9D9),
                child: Text(
                  name.isEmpty ? '?' : name[0].toUpperCase(),
                  style: const TextStyle(
                    fontSize: 44,
                    color: AppColors.darkColor,
                  ),
                ),
              ),
              const SizedBox(height: 36),
              AppTextFormField(
                hintText: 'Full Name',
                controller: _nameController,
                textInputAction: TextInputAction.next,
                validator: (v) =>
                    (v ?? '').trim().length < 3 ? 'Enter your full name' : null,
              ),
              const SizedBox(height: 12),
              AppTextFormField(
                hintText: 'Email',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: (v) =>
                    (v ?? '').contains('@') ? null : 'Enter a valid email',
              ),
              const SizedBox(height: 12),
              AppTextFormField(
                hintText: 'Phone',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.done,
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Phone is required' : null,
              ),
            ],
          ),
        );
      },
    );
  }
}
