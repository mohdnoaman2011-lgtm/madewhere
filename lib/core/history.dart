import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../screens/result_screen.dart';

const _key = 'history';
final history = ValueNotifier<List<String>>([]);

Future<void> loadHistory() async {
  final prefs = await SharedPreferences.getInstance();
  history.value = prefs.getStringList(_key) ?? [];
}

Future<void> _save(List<String> codes) async {
  history.value = codes;
  final prefs = await SharedPreferences.getInstance();
  await prefs.setStringList(_key, codes);
}

Future<void> clearHistory() => _save([]);

void openResult(BuildContext context, String code) {
  _save([code, ...history.value.where((c) => c != code)].take(100).toList());
  Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => ResultScreen(code: code)),
  );
}
