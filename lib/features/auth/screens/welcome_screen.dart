import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/red_header.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: ListView(padding: EdgeInsets.zero, children: [
      const RedHeader('Give blood, save a life',
          'Find donors and request blood when it matters.'),
      Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          const SizedBox(height: 40),
          AppButton('Create account',
              onPressed: () => context.push('/signup')),
          TextButton(
              onPressed: () => context.push('/login'),
              child: const Text('I already have an account')),
        ]),
      ),
    ]),
  );
}
