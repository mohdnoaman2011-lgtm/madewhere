import 'package:flutter/material.dart';

import '../core/barcode.dart';
import '../core/theme.dart';
import '../widgets/glass.dart';
import '../widgets/green_background.dart';
import '../core/lang.dart';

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
            padding: EdgeInsets.all(20),
            child: Glass(
              child: Column(
                children: [
                  Text(country?.flag ?? '🏳️',
                      style: TextStyle(fontSize: 80)),
                  if (isBarcode) ...[
                    Text(tr('Barcode registered in', 'بلد تسجيل الباركود'),
                        style: TextStyle(color: kAccent)),
                    Text(
                        country == null
                            ? tr('Unknown', 'غير معروف')
                            : tr(countryNamesEn[country.flag] ?? country.name,
                                country.name),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 34, fontWeight: FontWeight.bold)),
                    Divider(height: 32),
                    Text('${tr('Code', 'الرمز')}: $code'),
                    SizedBox(height: 8),
                    Text(tr('It may differ from the country of manufacture.',
                        'قد يختلف بلد التسجيل عن بلد التصنيع.'),
                        textAlign: TextAlign.center,
                        style: TextStyle(color: kMuted, fontSize: 13)),
                  ] else ...[
                    Text(tr('Code content', 'محتوى الرمز')),
                    SizedBox(height: 8),
                    SelectableText(code, textDirection: TextDirection.ltr),
                  ],
                  SizedBox(height: 24),
                  FilledButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(tr('Scan another product', 'فحص منتج آخر')),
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
