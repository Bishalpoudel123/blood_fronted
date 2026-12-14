import 'package:flutter/material.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/error_view.dart';
import '../../../shared/widgets/empty_view.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../shared/widgets/status_chip.dart';
import '../providers/blood_request_provider.dart';

class MyRequestsScreen extends StatefulWidget {
  const MyRequestsScreen({super.key});
  @override
  State<MyRequestsScreen> createState() => _State();
}

class _State extends State<MyRequestsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() => context.read<BloodRequestProvider>().load();

  Future<void> _open(String path) async {
    await context.push(path);
    if (mounted) _load();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<BloodRequestProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('My blood requests')),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _open('/requests/new'),
          icon: const Icon(Icons.add),
          label: const Text('New request')),
      body: p.loading
          ? const LoadingView()
          : RefreshIndicator(
        onRefresh: _load,
        child: ListView(padding: const EdgeInsets.all(12), children: [
          if (p.error != null)
            ErrorView(p.error!, onRetry: _load)
          else if (p.items.isEmpty)
            const EmptyView('No requests yet. Tap New request to add one.'),
          for (final r in p.items)
            Card(
              child: ListTile(
                leading: CircleAvatar(child: Text(r.text('bloodGroup'))),
                title: Text(r.text('patientName')),
                subtitle: Text(r.text('hospitalName')),
                trailing: StatusChip(r.text('status')),
                onTap: () => _open('/requests/${r.id}'),
              ),
            ),
        ]),
      ),
    );
  }
}
