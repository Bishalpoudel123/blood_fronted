import 'package:flutter/material.dart';
import '../../core/utils/date_utils.dart';

class DatePickerField extends StatelessWidget {
  const DatePickerField(this.label,
      {super.key,
        required this.value,
        required this.onChanged,
        this.required = true,
        this.future = false});
  final String label;
  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;
  final bool required;
  final bool future;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: TextFormField(
      key: ValueKey(value),
      readOnly: true,
      initialValue: value == null ? '' : ymd(value!),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(Icons.calendar_today),
        suffixIcon: !required && value != null
            ? IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => onChanged(null))
            : null,
      ),
      validator: (_) =>
      required && value == null ? 'Select a date' : null,
      onTap: () async {
        final d = await showDatePicker(
            context: context,
            initialDate: value ?? DateTime.now(),
            firstDate:
            future ? DateUtils.dateOnly(DateTime.now()) : DateTime(1940),
            lastDate: future
                ? DateTime.now().add(const Duration(days: 365))
                : DateTime.now());
        if (d != null) onChanged(d);
      },
    ),
  );
}
