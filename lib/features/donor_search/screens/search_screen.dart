import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/blood_group_dropdown.dart';
import '../../../shared/widgets/location_selector.dart';
import '../../donor/providers/donor_provider.dart';
import '../models/search_filter_model.dart';
import '../providers/donor_search_provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _State();
}

class _State extends State<SearchScreen> {
  final _form = GlobalKey<FormState>();
  String? _group;
  String _component = 'red_cells';
  int? _district;
  late Future<List<Map<String, dynamic>>> _districts = _load();

  Future<List<Map<String, dynamic>>> _load() =>
      context.read<DonorProvider>().repo.districts();

  void _search() {
    if (!_form.currentState!.validate()) return;
    context
        .read<DonorSearchProvider>()
        .search(SearchFilter(_group!, _component, _district!));
    context.push('/search/results');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Find donors')),
    body: Form(
      key: _form,
      child: ListView(padding: const EdgeInsets.all(20), children: [
        BloodGroupDropdown(value: _group, onChanged: (v) => _group = v),
        DropdownButtonFormField<String>(
          value: _component,
          decoration: const InputDecoration(labelText: 'Blood component'),
          items: const [
            DropdownMenuItem(
                value: 'whole_blood', child: Text('Whole blood')),
            DropdownMenuItem(value: 'red_cells', child: Text('Red cells')),
            DropdownMenuItem(value: 'plasma', child: Text('Plasma')),
            DropdownMenuItem(value: 'platelets', child: Text('Platelets')),
          ],
          onChanged: (v) => _component = v!,
        ),
        const SizedBox(height: 14),
        FutureBuilder(
          future: _districts,
          builder: (_, snap) {
            if (snap.hasError) {
              return TextButton(
                  onPressed: () => setState(() {
                    _districts = _load();
                  }),
                  child: Text('${snap.error} Tap to retry.'));
            }
            return LocationSelector(
                districts: snap.data ?? const [],
                value: _district,
                onChanged: (v) => _district = v);
          },
        ),
        AppButton('Search donors', onPressed: _search),
      ]),
    ),
  );
}
