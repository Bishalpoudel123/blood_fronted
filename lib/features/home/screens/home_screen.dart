import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/red_header.dart';
import '../../auth/providers/auth_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget _action(BuildContext context, IconData icon, String title, String text,
      [String? route]) =>
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        child: Material(
          color: AppColors.blush,
          borderRadius: BorderRadius.circular(20),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: CircleAvatar(
                radius: 28,
                backgroundColor: AppColors.red,
                child: Icon(icon, color: Colors.white)),
            title: Text(title,
                style: const TextStyle(
                    fontWeight: FontWeight.w800, color: AppColors.ink)),
            subtitle: Text(text),
            onTap: () => route != null
                ? context.push(route)
                : ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$title is not built yet.'))),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      body: ListView(padding: EdgeInsets.zero, children: [
        RedHeader('Hello, ${auth.user?.fullName ?? ''}',
            'What would you like to do today?'),
        _action(context, Icons.volunteer_activism, 'Donate blood',
            'Register as a donor', '/donor'),
        _action(context, Icons.local_hospital, 'Request blood',
            'Ask for blood for a patient', '/requests'),
        _action(context, Icons.search, 'Find donors',
            'Search by blood group and district', '/search'),
        _action(context, Icons.inbox, 'Incoming requests',
            'People asking for your blood', '/donations/incoming'),
        _action(context, Icons.send, 'Sent requests',
            'Track donors you contacted', '/donations/sent'),
        const SizedBox(height: 24),
        TextButton.icon(
            onPressed: auth.logout,
            icon: const Icon(Icons.logout),
            label: const Text('Log out')),
      ]),
    );
  }
}
