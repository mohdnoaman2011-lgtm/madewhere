import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

final isArabic = ValueNotifier<bool>(false);

String tr(String en, String ar) => isArabic.value ? ar : en;

Future<void> loadLanguage() async {
  final prefs = await SharedPreferences.getInstance();
  isArabic.value = prefs.getBool('arabic') ?? false;
}

Future<void> toggleLanguage() async {
  isArabic.value = !isArabic.value;
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('arabic', isArabic.value);
}

const countryNamesEn = {
  '🇺🇸': 'USA / Canada', '🇫🇷': 'France', '🇩🇪': 'Germany', '🇯🇵': 'Japan',
  '🇬🇧': 'United Kingdom', '🇧🇭': 'Bahrain', '🇲🇦': 'Morocco', '🇩🇿': 'Algeria',
  '🇹🇳': 'Tunisia', '🇪🇬': 'Egypt', '🇯🇴': 'Jordan', '🇰🇼': 'Kuwait',
  '🇸🇦': 'Saudi Arabia', '🇦🇪': 'UAE', '🇶🇦': 'Qatar', '🇨🇳': 'China',
  '🇮🇹': 'Italy', '🇪🇸': 'Spain', '🇹🇷': 'Turkey', '🇰🇷': 'South Korea',
  '🇮🇳': 'India', '🇮🇩': 'Indonesia', '🇲🇾': 'Malaysia',
};
