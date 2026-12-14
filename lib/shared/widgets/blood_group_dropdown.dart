import 'package:flutter/material.dart';

class BloodGroupDropdown extends StatelessWidget {
  const BloodGroupDropdown({super.key, this.value, required this.onChanged});
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: DropdownButtonFormField<String>(
      value: value,
      decoration: const InputDecoration(
          labelText: 'Blood group', prefixIcon: Icon(Icons.bloodtype)),
      items: [
        for (final g in ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'])
          DropdownMenuItem(value: g, child: Text(g)),
      ],
      onChanged: onChanged,
      validator: (v) => v == null ? 'Select a blood group' : null,
    ),
  );
}
