import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/status_chip.dart';
import '../models/blood_request_model.dart';
import '../providers/blood_request_provider.dart';

class RequestStatusScreen extends StatefulWidget {
  const RequestStatusScreen({super.key, required this.id});
  final String id;
  @override
  State<RequestStatusScreen> createState() => _State();
}

class _State extends State<RequestStatusScreen> {
  late final repo = context.read<BloodRequestProvider>().repo;
  late Future<BloodRequestModel> _future = repo.one(widget.id);

  Future<void> _cancel() async {
    final yes = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: const Text('Cancel this request?'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(c, false),
                child: const Text('Keep it')),
            TextButton(
                onPressed: () => Navigator.pop(c, true),
                child: const Text('Cancel request')),
          ],
        ));
    if (yes != true) return;
    try {
      await repo.cancel(widget.id);
      if (mounted) {
        setState(() {
          _future = repo.one(widget.id);
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Request status')),
    body: FutureBuilder<BloodRequestModel>(
      future: _future,
      builder: (_, snap) {
        if (snap.hasError) return Center(child: Text('${snap.error}'));
        final r = snap.data;
        if (r == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView(padding: const EdgeInsets.all(20), children: [
          Center(child: StatusChip(r.text('status'))),
          for (final e in {
            'Patient': 'patientName',
            'Blood group': 'bloodGroup',
            'Component': 'component',
            'Units': 'units',
            'Needed by': 'requiredDate',
            'Emergency level': 'emergencyLevel',
            'Hospital': 'hospitalName',
            'Hospital address': 'hospitalAddress',
            'Contact number': 'contactNumber',
          }.entries)
            ListTile(title: Text(e.key), subtitle: Text(r.text(e.value))),
          if (r.text('status') == 'open')
            AppButton('Cancel request', onPressed: _cancel),
        ]);
      },
    ),
  );
}
