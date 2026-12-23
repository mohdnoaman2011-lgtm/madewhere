import 'package:flutter/material.dart';

import '../core/barcode.dart';
import '../core/history.dart';
import '../widgets/glass.dart';

class ManualPage extends StatefulWidget {
  const ManualPage({super.key});

  @override
  State<ManualPage> createState() => _ManualPageState();
}

class _ManualPageState extends State<ManualPage> {
  final _input = TextEditingController();
  String? _error;

  void _search() {
    final code = _input.text.trim();
    final valid = isValidBarcode(code);
    setState(() => _error = valid ? null : 'تحقق من الرقم المكتوب');
    if (valid) openResult(context, code);
  }

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Glass(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _input,
                keyboardType: TextInputType.number,
                textDirection: TextDirection.ltr,
                textAlign: TextAlign.center,
                maxLength: 13,
                onSubmitted: (_) => _search(),
                decoration: InputDecoration(
                  labelText: 'رقم الباركود',
                  errorText: _error,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(onPressed: _search, child: const Text('بحث')),
            ],
          ),
        ),
      ),
    );
  }
}
