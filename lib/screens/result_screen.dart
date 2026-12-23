import 'package:flutter/material.dart';

import '../core/barcode.dart';
import '../core/theme.dart';
import '../widgets/glass.dart';
import '../widgets/green_background.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    final isBarcode = isValidBarcode(code);
    final country = isBarcode ? countryOf(code) : null;
    return Scaffold(
      body: GreenBackground(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Glass(
              child: Column(
                children: [
                  Text(country?.flag ?? '🏳️',
                      style: const TextStyle(fontSize: 80)),
                  if (isBarcode) ...[
                    const Text('بلد تسجيل الباركود',
                        style: TextStyle(color: kAccent)),
                    Text(country?.name ?? 'غير معروف',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 34, fontWeight: FontWeight.bold)),
                    const Divider(height: 32),
                    Text('الرمز: $code'),
                    const SizedBox(height: 8),
                    const Text('قد يختلف بلد التسجيل عن بلد التصنيع.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: kMuted, fontSize: 13)),
                  ] else ...[
                    const Text('محتوى الرمز'),
                    const SizedBox(height: 8),
                    SelectableText(code, textDirection: TextDirection.ltr),
                  ],
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('فحص منتج آخر'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
