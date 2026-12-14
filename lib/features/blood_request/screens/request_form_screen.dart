import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/blood_group_dropdown.dart';
import '../../../shared/widgets/date_picker_field.dart';
import '../../../shared/widgets/location_selector.dart';
import '../../donor/providers/donor_provider.dart';
import '../providers/blood_request_provider.dart';

class RequestFormScreen extends StatefulWidget {
  const RequestFormScreen({super.key});
  @override
  State<RequestFormScreen> createState() => _State();
}

class _State extends State<RequestFormScreen> {
  final _form = GlobalKey<FormState>();
  final _c = List.generate(9, (_) => TextEditingController());
  String? _group, _component;
  String _level = 'normal';
  DateTime? _date;
  int? _district;
  List<Map<String, dynamic>> _districts = [];
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _loadDistricts();
  }

  void _say(String t) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t)));

  Future<void> _loadDistricts() async {
    try {
      final rows = await context.read<DonorProvider>().repo.districts();
      if (mounted) setState(() => _districts = rows);
    } catch (e) {
      if (mounted) _say('$e');
    }
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) {
      return _say('Check the highlighted fields.');
    }
    setState(() => _busy = true);
    String t(int i) => _c[i].text.trim();
    try {
      await context.read<BloodRequestProvider>().repo.create({
        'patientName': t(0),
        'bloodGroup': _group,
        'component': _component,
        'requiredDate': ymd(_date!),
        'condition': t(1),
        'hospitalName': t(2),
        'hospitalAddress': t(3),
        'redCrossAddress': t(4),
        'familyMemberName': t(5),
        'contactNumber': t(6),
        'units': int.parse(t(7)),
        'additionalInfo': t(8),
        'emergencyLevel': _level,
        'districtId': _district,
      });
      if (!mounted) return;
      _say('Blood request submitted.');
      context.pop();
    } catch (e) {
      if (mounted) {
        _say('$e');
        setState(() => _busy = false);
      }
    }
  }

  Widget _text(int i, String label, IconData icon,
      {bool optional = false}) =>
      AppTextField(label, _c[i], icon,
          validator: optional
              ? null
              : (v) => (v ?? '').trim().isEmpty
              ? 'This field is required'
              : null);

  @override
  void dispose() {
    for (final c in _c) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Request blood')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _form,
        child: Column(children: [
          _text(0, 'Patient full name', Icons.person),
          BloodGroupDropdown(value: _group, onChanged: (v) => _group = v),
          DropdownButtonFormField<String>(
            value: _component,
            decoration:
            const InputDecoration(labelText: 'Blood component'),
            items: const [
              DropdownMenuItem(
                  value: 'whole_blood', child: Text('Whole blood')),
              DropdownMenuItem(
                  value: 'red_cells', child: Text('Red cells')),
              DropdownMenuItem(value: 'plasma', child: Text('Plasma')),
              DropdownMenuItem(
                  value: 'platelets', child: Text('Platelets')),
            ],
            onChanged: (v) => _component = v,
            validator: (v) => v == null ? 'Select a component' : null,
          ),
          const SizedBox(height: 14),
          AppTextField('Units required', _c[7], Icons.numbers,
              keyboard: TextInputType.number,
              validator: (v) => (int.tryParse(v ?? '') ?? 0) > 0
                  ? null
                  : 'Enter number of units'),
          DatePickerField('Blood required date',
              value: _date,
              future: true,
              onChanged: (v) => setState(() => _date = v)),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'normal', label: Text('Normal')),
              ButtonSegment(value: 'urgent', label: Text('Urgent')),
              ButtonSegment(value: 'critical', label: Text('Critical')),
            ],
            selected: {_level},
            onSelectionChanged: (s) => setState(() => _level = s.first),
          ),
          if (_level == 'critical')
            const Text('Also contact the hospital blood bank now.',
                style: TextStyle(color: Colors.red)),
          const SizedBox(height: 14),
          _text(1, 'Disease / medical condition', Icons.medical_services),
          _text(2, 'Hospital name', Icons.local_hospital),
          _text(3, 'Hospital address', Icons.place),
          LocationSelector(
              districts: _districts,
              value: _district,
              onChanged: (v) => _district = v),
          if (_districts.isEmpty)
            TextButton(
                onPressed: _loadDistricts,
                child: const Text('Reload districts')),
          _text(4, 'Red Cross address (optional)', Icons.add_location,
              optional: true),
          _text(5, 'Family member name', Icons.family_restroom),
          AppTextField('Contact number', _c[6], Icons.phone,
              validator: Validators.phone, keyboard: TextInputType.phone),
          _text(8, 'Additional information (optional)', Icons.notes,
              optional: true),
          AppButton('Submit request', onPressed: _submit, busy: _busy),
        ]),
      ),
    ),
  );
}
