import 'package:flutter/material.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/error_view.dart';
import '../../../shared/widgets/empty_view.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/donor_search_provider.dart';
import '../widgets/donor_card.dart';

class DonorListScreen extends StatelessWidget {
  const DonorListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<DonorSearchProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Available donors')),
      body: p.loading
          ? const LoadingView()
          : p.error != null
          ? ErrorView(p.error!)
          : p.results.isEmpty
          ? const EmptyView(
          'No matching donors in this district. Contact the hospital blood bank.')
          : ListView(padding: const EdgeInsets.all(12), children: [
        for (final d in p.results)
          DonorCard(d,
              onTap: () => context.push('/search/donor', extra: d)),
      ]),
    );
  }
}
