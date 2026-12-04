import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/api/api_result.dart';
import '../../../core/cubit/request_cubit.dart';
import '../../../core/cubit/request_state.dart';
import '../../../core/helpers/request_listener.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/widgets/app_text_button.dart';
import '../../../core/widgets/form_page.dart';
import '../data/repo/auth_repo.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.email});

  final String email;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const _length = 6;
  final _controllers = List.generate(_length, (_) => TextEditingController());
  final _focusNodes = List.generate(_length, (_) => FocusNode());

  String get _code => _controllers.map((c) => c.text).join();

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onChanged(int index, String value) {
    if (value.isNotEmpty && index < _length - 1) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    setState(() {});
  }

  void _verify() {
    FocusScope.of(context).unfocus();
    if (_code.length < _length) {
      showMessage(context, 'Enter the 6-digit code');
      return;
    }
    context.read<RequestCubit>().run(() => AuthRepo().verifyResetCode(_code));
  }

  Future<void> _resend() async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await AuthRepo().forgotPassword(widget.email);
    final message = switch (result) {
      Success(:final data) => data,
      Failure(:final errorMessage) => errorMessage,
    };
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Widget _box(int index) {
    final filled = _controllers[index].text.isNotEmpty;
    return SizedBox(
      width: 48,
      height: 60,
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        autofocus: index == 0,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: (v) => _onChanged(index, v),
        style: TextStyle(fontSize: 22, color: context.palette.text),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: context.palette.surface,
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: filled ? AppColors.primaryColor : context.palette.border,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: AppColors.primaryColor,
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RequestCubit, RequestState>(
      listener: (context, state) {
        showRequestError(context, state);
        if (state is RequestSuccess) {
          Navigator.pushNamed(
            context,
            AppRoutes.createPasswordScreen,
            arguments: widget.email,
          );
        }
      },
      builder: (context, state) {
        return FormPage(
          title: 'OTP Verification',
          subtitle:
              'Enter the verification code we just sent on your email address.',
          bottom: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Didn’t received code? ',
                style: TextStyle(fontSize: 14, color: context.palette.text),
              ),
              GestureDetector(
                onTap: _resend,
                child: const Text(
                  'Resend',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(_length, _box),
            ),
            const SizedBox(height: 38),
            AppTextButton(
              text: 'Verify',
              isLoading: state is RequestLoading,
              onPressed: _verify,
            ),
          ],
        );
      },
    );
  }
}
