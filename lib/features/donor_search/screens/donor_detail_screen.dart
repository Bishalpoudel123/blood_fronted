import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../shared/widgets/app_button.dart';
import '../../blood_request/models/blood_request_model.dart';
import '../../blood_request/providers/blood_request_provider.dart';
import '../../donation_request/providers/donation_request_provider.dart';
import '../models/donor_result_model.dart';

class DonorDetailScreen extends StatefulWidget {
  const DonorDetailScreen({super.key, required this.donor});
  final DonorResult donor;
  @override
  State<DonorDetailScreen> createState() => _State();
}

class _State extends State<DonorDetailScreen> {
  bool _busy = false;

  void _say(String t) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t)));

  Future<void> _send() async {
    setState(() => _busy = true);
    final donations = context.read<DonationRequestProvider>().repo;
    try {
      final mine = await context.read<BloodRequestProvider>().repo.mine();
      final open = mine.where((r) => r.text('status') == 'open').toList();
      if (!mounted) return;
      if (open.isEmpty) {
        _say('Create a blood request first.');
      } else {
        final chosen = await showModalBottomSheet<BloodRequestModel>(
            context: context,
            builder: (c) => ListView(shrinkWrap: true, children: [
              const ListTile(title: Text('Which patient is this for?')),
              for (final r in open)
                ListTile(
                    title: Text(r.text('patientName')),
                    subtitle: Text(r.text('hospitalName')),
                    onTap: () => Navigator.pop(c, r)),
            ]));
        if (chosen != null) {
          await donations.send(widget.donor.id, chosen.id);
          if (mounted) _say('Request sent. Check Sent requests for the reply.');
        }
      }
    } catch (e) {
      if (mounted) _say('$e');
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.donor;
    return Scaffold(
      appBar: AppBar(title: Text(d.name)),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        for (final e in {
          'Blood group': d.bloodGroup,
          'District': d.district,
          'Last donation': d.lastDonation ?? 'Never donated',
          'Availability': d.status,
        }.entries)
          ListTile(title: Text(e.key), subtitle: Text(e.value)),
        AppButton('Send donation request', onPressed: _send, busy: _busy),
      ]),
    );
  }
}
