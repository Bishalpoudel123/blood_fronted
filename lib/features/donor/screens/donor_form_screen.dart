import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/services/location_service.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/blood_group_dropdown.dart';
import '../../../shared/widgets/date_picker_field.dart';
import '../../../shared/widgets/location_selector.dart';
import '../models/donor_model.dart';
import '../providers/donor_provider.dart';

class DonorFormScreen extends StatefulWidget {
  const DonorFormScreen({super.key, this.existing});
  final DonorModel? existing;
  @override
  State<DonorFormScreen> createState() => _State();
}

class _State extends State<DonorFormScreen> {
  final _form = GlobalKey<FormState>();
  late final d = widget.existing ?? DonorModel({});
  late final _name = TextEditingController(text: d.text('fullName'));
  late final _address = TextEditingController(text: d.text('address'));
  late final _phone = TextEditingController(text: d.text('phone'));
  late final _weight = TextEditingController(text: d.text('weightKg'));
  late final _meds = TextEditingController(text: d.text('medicationDetails'));
  late final _health = TextEditingController(text: d.text('healthInfo'));
  late DateTime? _dob = d.date('dateOfBirth');
  late DateTime? _last = d.date('lastDonationDate');
  late String? _gender = d.data['gender'];
  late String? _group = d.data['bloodGroup'];
  late int? _district = d.data['districtId'];
  late bool? _medication = d.data['onMedication'];
  late bool? _willing = d.data['willing'];
  late bool _discoverable = d.flag('discoverable');
  late bool _sharePhone = d.flag('sharePhone');
  late double? _lat = (d.data['latitude'] as num?)?.toDouble();
  late double? _lng = (d.data['longitude'] as num?)?.toDouble();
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

  Future<void> _locate() async {
    try {
      final p = await LocationService.current();
      if (!mounted) return;
      if (p == null) return _say('Turn on location and allow permission.');
      setState(() {
        _lat = p.latitude;
        _lng = p.longitude;
      });
    } catch (_) {
      if (mounted) _say('Could not get your location.');
    }
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) {
      return _say('Check the highlighted fields.');
    }
    setState(() => _busy = true);
    try {
      await context.read<DonorProvider>().save({
        'fullName': _name.text.trim(),
        'dateOfBirth': ymd(_dob!),
        'gender': _gender,
        'bloodGroup': _group,
        'lastDonationDate': _last == null ? null : ymd(_last!),
        'districtId': _district,
        'latitude': _lat,
        'longitude': _lng,
        'address': _address.text.trim(),
        'phone': _phone.text.trim(),
        'weightKg': double.parse(_weight.text),
        'onMedication': _medication,
        'medicationDetails': _medication! ? _meds.text.trim() : null,
        'willing': _willing,
        'discoverable': _discoverable,
        'sharePhone': _sharePhone,
        'healthInfo': _health.text.trim(),
      });
      if (!mounted) return;
      _say('Donor profile saved.');
      context.pop();
    } catch (e) {
      if (mounted) {
        _say('$e');
        setState(() => _busy = false);
      }
    }
  }

  Widget _yesNo(String label, bool? value, ValueChanged<bool> onChanged) =>
      FormField<bool>(
        validator: (_) => value == null ? 'Choose yes or no' : null,
        builder: (field) => InputDecorator(
          decoration:
          InputDecoration(labelText: label, errorText: field.errorText),
          child: Wrap(spacing: 8, children: [
            for (final v in [true, false])
              ChoiceChip(
                  label: Text(v ? 'Yes' : 'No'),
                  selected: value == v,
                  onSelected: (_) => onChanged(v)),
          ]),
        ),
      );

  @override
  void dispose() {
    for (final c in [_name, _address, _phone, _weight, _meds, _health]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _needed(String? v) =>
      (v ?? '').trim().isEmpty ? 'This field is required' : null;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Donor registration')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _form,
        child: Column(children: [
          AppTextField('Full name', _name, Icons.person,
              validator: Validators.name),
          DatePickerField('Date of birth',
              value: _dob, onChanged: (v) => setState(() => _dob = v)),
          if (_dob != null) Text('Age: ${ageFrom(_dob!)} years'),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _gender,
            decoration: const InputDecoration(labelText: 'Gender'),
            items: [
              for (final g in ['Female', 'Male', 'Other'])
                DropdownMenuItem(value: g, child: Text(g)),
            ],
            onChanged: (v) => _gender = v,
            validator: (v) => v == null ? 'Select gender' : null,
          ),
          const SizedBox(height: 14),
          BloodGroupDropdown(value: _group, onChanged: (v) => _group = v),
          DatePickerField('Last donation date (empty if never)',
              value: _last,
              required: false,
              onChanged: (v) => setState(() => _last = v)),
          if (_last != null)
            Text('${monthsSince(_last!)} months since last donation'),
          const SizedBox(height: 8),
          LocationSelector(
              districts: _districts,
              value: _district,
              onChanged: (v) => _district = v),
          if (_districts.isEmpty)
            TextButton(
                onPressed: _loadDistricts,
                child: const Text('Reload districts')),
          OutlinedButton.icon(
              onPressed: _locate,
              icon: const Icon(Icons.my_location),
              label: Text(_lat == null
                  ? 'Add current location'
                  : 'Location added')),
          const SizedBox(height: 14),
          AppTextField('Current address', _address, Icons.home,
              validator: _needed),
          AppTextField('Phone number', _phone, Icons.phone,
              validator: Validators.phone, keyboard: TextInputType.phone),
          AppTextField('Weight (kg)', _weight, Icons.monitor_weight,
              keyboard: TextInputType.number, validator: (v) {
                final w = double.tryParse(v ?? '');
                return w == null || w < 30 || w > 250
                    ? 'Enter your weight in kg'
                    : null;
              }),
          _yesNo('Taking any medication?', _medication,
                  (v) => setState(() => _medication = v)),
          const SizedBox(height: 14),
          if (_medication == true)
            AppTextField('Medication details', _meds, Icons.medication,
                validator: _needed),
          _yesNo('Willing to donate now?', _willing,
                  (v) => setState(() => _willing = v)),
          const SizedBox(height: 14),
          AppTextField(
              'Health information (optional)', _health, Icons.notes),
          SwitchListTile(
              title: const Text('Show me in donor search'),
              value: _discoverable,
              onChanged: (v) => setState(() => _discoverable = v)),
          SwitchListTile(
              title: const Text('Allow requesters to call me'),
              value: _sharePhone,
              onChanged: (v) => setState(() => _sharePhone = v)),
          const SizedBox(height: 14),
          AppButton('Save donor profile', onPressed: _submit, busy: _busy),
        ]),
      ),
    ),
  );
}
