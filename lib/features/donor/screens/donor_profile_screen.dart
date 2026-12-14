import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/date_utils.dart';
import '../../../shared/widgets/app_button.dart';
import '../providers/donor_provider.dart';

class DonorProfileScreen extends StatefulWidget {
  const DonorProfileScreen({super.key});
  @override
  State<DonorProfileScreen> createState() => _State();
}

class _State extends State<DonorProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance
        .addPostFrameCallback((_) => context.read<DonorProvider>().load());
  }

  Widget _row(String label, String value) =>
      ListTile(title: Text(label), subtitle: Text(value));

  @override
  Widget build(BuildContext context) {
    final p = context.watch<DonorProvider>();
    final d = p.donor;
    final last = d?.date('lastDonationDate');
    return Scaffold(
      appBar: AppBar(title: const Text('My donor profile')),
      body: p.loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(padding: const EdgeInsets.all(20), children: [
        if (p.error != null) ...[
          Text(p.error!),
          const SizedBox(height: 16),
          AppButton('Try again', onPressed: p.load),
        ] else if (d == null) ...[
          const Text('You are not registered as a donor yet.'),
          const SizedBox(height: 16),
          AppButton('Register as donor',
              onPressed: () => context.push('/donor/form')),
        ] else ...[
          _row('Name', d.text('fullName')),
          _row('Blood group', d.text('bloodGroup')),
          _row(
              'Last donation',
              last == null
                  ? 'Never donated'
                  : '${ymd(last)} (${monthsSince(last)} months ago)'),
          _row('Availability',
              d.flag('willing') ? 'Willing to donate' : 'Not available'),
          const SizedBox(height: 16),
          AppButton('Edit profile',
              onPressed: () => context.push('/donor/form', extra: d)),
        ],
      ]),
    );
  }
}
