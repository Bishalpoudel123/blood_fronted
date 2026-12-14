import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/config/api_endpoints.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/auth_form_page.dart';
import '../providers/auth_provider.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key, required this.email});
  final String email;
  @override
  State<ResetPasswordScreen> createState() => _State();
}

class _State extends State<ResetPasswordScreen> {
  final _code = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  Future<void> _reset() async {
    await context.read<AuthProvider>().send(Api.reset, {
      'email': widget.email,
      'code': _code.text,
      'password': _password.text,
    });
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password changed. Log in again.')));
    context.go('/login');
  }

  @override
  void dispose() {
    _code.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AuthFormPage(
    title: 'Reset password',
    subtitle: 'Enter the code sent to ${widget.email}',
    fields: [
      AppTextField('6-digit code', _code, Icons.pin_outlined,
          validator: Validators.code, keyboard: TextInputType.number),
      AppTextField('New password', _password, Icons.lock_outline,
          validator: Validators.password, obscure: true),
      AppTextField('Confirm password', _confirm, Icons.lock_outline,
          validator: (v) =>
          v == _password.text ? null : 'Passwords do not match',
          obscure: true),
    ],
    action: 'Change password',
    onSubmit: _reset,
  );
}
