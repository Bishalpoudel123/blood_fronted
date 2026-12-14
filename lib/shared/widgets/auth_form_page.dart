import 'package:flutter/material.dart';
import '../../core/errors/api_exception.dart';
import 'app_button.dart';
import 'red_header.dart';

/// Red header, validated fields and one busy-aware submit button.
class AuthFormPage extends StatefulWidget {
  const AuthFormPage(
      {super.key,
        required this.title,
        required this.subtitle,
        required this.fields,
        required this.action,
        required this.onSubmit,
        this.footer});
  final String title;
  final String subtitle;
  final List<Widget> fields;
  final String action;
  final Future<void> Function() onSubmit;
  final Widget? footer;

  @override
  State<AuthFormPage> createState() => _AuthFormPageState();
}

class _AuthFormPageState extends State<AuthFormPage> {
  final _form = GlobalKey<FormState>();
  bool _busy = false;

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await widget.onSubmit();
    } on ApiException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SingleChildScrollView(
      child: Column(children: [
        RedHeader(widget.title, widget.subtitle),
        Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _form,
            child: Column(children: [
              ...widget.fields,
              AppButton(widget.action, onPressed: _submit, busy: _busy),
              if (widget.footer != null) widget.footer!,
            ]),
          ),
        ),
      ]),
    ),
  );
}
