import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/config/api_endpoints.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/auth_form_page.dart';
import '../providers/auth_provider.dart';
import '../../../core/errors/api_exception.dart';

class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({super.key, required this.email});
  final String email;
  @override
  State<EmailVerificationScreen> createState() => _State();
}

class _State extends State<EmailVerificationScreen> {
  final _code = TextEditingController();

  void _say(String text) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(text)));

  Future<void> _verify() async {
    await context.read<AuthProvider>().send(
        Api.verifyEmail, {'email': widget.email, 'code': _code.text});
    if (!mounted) return;
    _say('Email verified. You can log in now.');
    context.go('/login');
  }

  Future<void> _resend() async {
    try {
      await context
          .read<AuthProvider>()
          .send(Api.resend, {'email': widget.email});
      if (mounted) _say('A new code has been sent.');
    } on ApiException catch (e) {
      if (mounted) _say(e.message);
    }
  }

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AuthFormPage(
    title: 'Verify your email',
    subtitle: 'Enter the code sent to ${widget.email}',
    fields: [
      AppTextField('6-digit code', _code, Icons.pin_outlined,
          validator: Validators.code, keyboard: TextInputType.number),
    ],
    action: 'Verify email',
    onSubmit: _verify,
    footer: TextButton(onPressed: _resend, child: const Text('Resend code')),
  );
}
