import 'package:flutter/material.dart';

class LocationSelector extends StatelessWidget {
  const LocationSelector(
      {super.key,
        required this.districts,
        required this.value,
        required this.onChanged});

  /// Rows from the API: {id, name}
  final List<Map<String, dynamic>> districts;
  final int? value;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: DropdownButtonFormField<int>(
      value: districts.any((d) => d['id'] == value) ? value : null,
      isExpanded: true,
      decoration: const InputDecoration(
          labelText: 'District', prefixIcon: Icon(Icons.location_city)),
      items: [
        for (final d in districts)
          DropdownMenuItem(
              value: d['id'] as int, child: Text(d['name'] as String)),
      ],
      onChanged: onChanged,
      validator: (v) => v == null ? 'Select your district' : null,
    ),
  );
}
