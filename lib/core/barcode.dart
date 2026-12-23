/// Country where the barcode is registered (GS1 prefix), or null if unknown.
({String name, String flag})? countryOf(String code) {
  // A 12-digit UPC-A is an EAN-13 with a leading zero.
  final full = code.length == 12 ? '0$code' : code;
  final p = int.parse(full.substring(0, 3));
  const ranges = [
    (0, 19, 'الولايات المتحدة / كندا', '🇺🇸'),
    (30, 39, 'الولايات المتحدة / كندا', '🇺🇸'),
    (60, 139, 'الولايات المتحدة / كندا', '🇺🇸'),
    (300, 379, 'فرنسا', '🇫🇷'),
    (400, 440, 'ألمانيا', '🇩🇪'),
    (450, 459, 'اليابان', '🇯🇵'),
    (490, 499, 'اليابان', '🇯🇵'),
    (500, 509, 'المملكة المتحدة', '🇬🇧'),
    (608, 608, 'البحرين', '🇧🇭'),
    (611, 611, 'المغرب', '🇲🇦'),
    (613, 613, 'الجزائر', '🇩🇿'),
    (619, 619, 'تونس', '🇹🇳'),
    (622, 622, 'مصر', '🇪🇬'),
    (625, 625, 'الأردن', '🇯🇴'),
    (627, 627, 'الكويت', '🇰🇼'),
    (628, 628, 'السعودية', '🇸🇦'),
    (629, 629, 'الإمارات', '🇦🇪'),
    (630, 630, 'قطر', '🇶🇦'),
    (690, 699, 'الصين', '🇨🇳'),
    (800, 839, 'إيطاليا', '🇮🇹'),
    (840, 849, 'إسبانيا', '🇪🇸'),
    (868, 869, 'تركيا', '🇹🇷'),
    (880, 881, 'كوريا الجنوبية', '🇰🇷'),
    (890, 890, 'الهند', '🇮🇳'),
    (899, 899, 'إندونيسيا', '🇮🇩'),
    (955, 955, 'ماليزيا', '🇲🇾'),
  ];
  for (final (from, to, name, flag) in ranges) {
    if (p >= from && p <= to) return (name: name, flag: flag);
  }
  return null;
}

/// Validates length (8, 12, 13) and the GS1 check digit.
bool isValidBarcode(String code) {
  if (!RegExp(r'^([0-9]{8}|[0-9]{12,13})$').hasMatch(code)) return false;
  var sum = 0;
  for (var i = 0; i < code.length - 1; i++) {
    final digit = int.parse(code[code.length - 2 - i]);
    sum += i.isEven ? digit * 3 : digit;
  }
  return (10 - sum % 10) % 10 == int.parse(code[code.length - 1]);
}
