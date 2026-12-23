import 'package:flutter/material.dart';

import '../screens/result_screen.dart';

final history = ValueNotifier<List<String>>([]);

void openResult(BuildContext context, String code) {
  history.value = [code, ...history.value.where((c) => c != code)];
  Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => ResultScreen(code: code)),
  );
}
