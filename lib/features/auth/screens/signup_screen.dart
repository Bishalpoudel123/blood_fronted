import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/red_header.dart';
import '../providers/auth_provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _form = GlobalKey<FormState>();
  final _c = List.generate(5, (_) => TextEditingController());
  bool _busy = false;

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await context.read<AuthProvider>().register({
        'fullName': _c[0].text.trim(),
        'email': _c[1].text.trim(),
        'phone': _c[2].text.trim(),
        'password': _c[3].text,
      });
      messenger.showSnackBar(const SnackBar(
          content: Text('Account created. Enter the code sent to your email.')));
      if (mounted) context.pushReplacement(Uri(
          path: '/verify-email',
          queryParameters: {'email': _c[1].text.trim()}).toString());
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('$e')));
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  void dispose() {
    for (final c in _c) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SingleChildScrollView(
      child: Column(children: [
        const RedHeader('Create account', 'One account to donate or request.'),
        Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _form,
            child: Column(children: [
              AppTextField('Full name', _c[0], Icons.person_outline,
                  validator: Validators.name),
              AppTextField('Email', _c[1], Icons.mail_outline,
                  validator: Validators.email,
                  keyboard: TextInputType.emailAddress),
              AppTextField('Phone number', _c[2], Icons.phone_outlined,
                  validator: Validators.phone, keyboard: TextInputType.phone),
              AppTextField('Password', _c[3], Icons.lock_outline,
                  validator: Validators.password, obscure: true),
              AppTextField('Confirm password', _c[4], Icons.lock_outline,
                  validator: (v) =>
                  v == _c[3].text ? null : 'Passwords do not match',
                  obscure: true),
              AppButton('Create account', onPressed: _submit, busy: _busy),
            ]),
          ),
        ),
      ]),
    ),
  );
}
