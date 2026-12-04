import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import 'app_text_form_field.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.hintText,
    required this.controller,
    this.validator,
    this.textInputAction = TextInputAction.next,
  });

  final String hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputAction textInputAction;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      hintText: widget.hintText,
      controller: widget.controller,
      obscureText: _hidden,
      textInputAction: widget.textInputAction,
      validator: widget.validator,
      suffixIcon: IconButton(
        onPressed: () => setState(() => _hidden = !_hidden),
        icon: Icon(
          _hidden ? Icons.visibility : Icons.visibility_off,
          color: context.palette.subText,
          size: 22,
        ),
      ),
    );
  }
}
