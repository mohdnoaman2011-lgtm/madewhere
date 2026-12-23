import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../widgets/glass.dart';

class ScanPage extends StatelessWidget {
  const ScanPage({super.key, required this.onScan, required this.onManual});

  final VoidCallback onScan;
  final VoidCallback onManual;

  Widget _tile(IconData icon, String label, VoidCallback onTap, bool primary) {
    return Expanded(
      child: AspectRatio(
        aspectRatio: 1,
        child: FilledButton(
          onPressed: onTap,
          style: FilledButton.styleFrom(
            backgroundColor: primary ? kAccent : Colors.white10,
            foregroundColor: primary ? kOnAccent : Colors.white,
            padding: const EdgeInsets.all(8),
            elevation: primary ? 12 : 0,
            shadowColor: kAccent,
            side: primary ? null : const BorderSide(color: Color(0x996EE7B7)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48),
              const SizedBox(height: 16),
              Text(label, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const AspectRatio(
              aspectRatio: 1,
              child: Glass(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    children: [
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: Color(0x2934D399),
                          borderRadius: BorderRadius.all(Radius.circular(40)),
                          border: Border.fromBorderSide(
                              BorderSide(color: Color(0x736EE7B7))),
                          boxShadow: [
                            BoxShadow(color: Color(0x4D34D399), blurRadius: 48),
                          ],
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(30),
                          child: Icon(Icons.qr_code_scanner,
                              size: 80, color: Color(0xFFD1FAE5)),
                        ),
                      ),
                      SizedBox(height: 20),
                      Text('MadeWhere',
                          style: TextStyle(
                              fontSize: 44, fontWeight: FontWeight.bold)),
                      Text('Scan products to discover their origin',
                          textDirection: TextDirection.ltr,
                          style: TextStyle(color: kMuted)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              textDirection: TextDirection.ltr,
              children: [
                _tile(Icons.qr_code_scanner, 'Start Scanning', onScan, true),
                const SizedBox(width: 14),
                _tile(Icons.keyboard, 'Enter Manually', onManual, false),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
