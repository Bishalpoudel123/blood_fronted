import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/red_header.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await context.read<AuthProvider>().login(_email.text.trim(), _password.text);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$e')));
      }
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: ListView(padding: EdgeInsets.zero, children: [
      const RedHeader('Welcome back', 'Log in to continue.'),
      Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _form,
          child: Column(children: [
            AppTextField('Email', _email, Icons.mail_outline,
                validator: Validators.email,
                keyboard: TextInputType.emailAddress),
            AppTextField('Password', _password, Icons.lock_outline,
                validator: Validators.password, obscure: true),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                  onPressed: () => context.push('/forgot-password'),
                  child: const Text('Forgot password?')),
            ),
            TextButton(
                onPressed: () {
                  final email = _email.text.trim();
                  if (Validators.email(email) != null) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text('Enter your email first')));
                    return;
                  }
                  context.push(Uri(
                      path: '/verify-email',
                      queryParameters: {'email': email}).toString());
                },
                child: const Text('Verify my email')),
            AppButton('Log in', onPressed: _submit, busy: _busy),
            TextButton(
                onPressed: () => context.pushReplacement('/signup'),
                child: const Text('Create a new account')),
          ]),
        ),
      ),
    ]),
  );
}
