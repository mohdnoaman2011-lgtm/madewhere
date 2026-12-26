import 'package:flutter/material.dart';

import '../core/history.dart';
import '../core/theme.dart';
import '../widgets/glass.dart';
import '../widgets/green_background.dart';
import 'history_page.dart';
import 'manual_page.dart';
import 'scan_page.dart';
import 'scanner_sheet.dart';
import '../core/lang.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  var _tab = 0;

  Future<void> _scan() async {
    final code = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: Colors.black,
      builder: (_) => ScannerSheet(),
    );
    if (code != null && mounted) openResult(context, code);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ScanPage(onScan: _scan, onManual: () => setState(() => _tab = 2)),
      HistoryPage(),
      ManualPage(),
    ];
    return Scaffold(
      body: GreenBackground(
        child: Column(
          children: [
            Expanded(child: pages[_tab]),
            Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Glass(
                padding: EdgeInsets.zero,
                child: NavigationBar(
                  height: 68,
                  selectedIndex: _tab,
                  backgroundColor: Colors.transparent,
                  indicatorColor: kAccent.withValues(alpha: 0.3),
                  onDestinationSelected: (i) => setState(() => _tab = i),
                  destinations: [
                    NavigationDestination(
                        icon: Icon(Icons.qr_code_scanner), label: tr('Scan', 'مسح')),
                    NavigationDestination(
                        icon: Icon(Icons.history), label: tr('History', 'السجل')),
                    NavigationDestination(
                        icon: Icon(Icons.keyboard), label: tr('Manual', 'يدوي')),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
