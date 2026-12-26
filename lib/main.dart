import 'package:flutter/material.dart';

import 'core/history.dart';
import 'core/lang.dart';
import 'core/theme.dart';
import 'screens/home_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadHistory();
  await loadLanguage();
  runApp(
    ValueListenableBuilder<bool>(
      valueListenable: isArabic,
      builder: (_, arabic, __) => MadeWhereApp(key: ValueKey(arabic)),
    ),
  );
}

class MadeWhereApp extends StatelessWidget {
  const MadeWhereApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MadeWhere',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kAccent,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: kBg,
      ),
      builder: (context, child) =>
          Directionality(
        textDirection: isArabic.value ? TextDirection.rtl : TextDirection.ltr,
        child: child!,
      ),
      home: const HomeShell(),
    );
  }
}
