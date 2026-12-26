import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../widgets/glass.dart';
import '../core/lang.dart';

class ScanPage extends StatelessWidget {
  const ScanPage({super.key, required this.onScan, required this.onManual});

  final VoidCallback onScan;
  final VoidCallback onManual;

  Widget _tile(IconData icon, String label, VoidCallback onTap, bool primary) {
    return SizedBox(
      width: double.infinity,
      height: 64,
      child: FilledButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 28),
        label: Text(label, style: TextStyle(fontSize: 17)),
        style: FilledButton.styleFrom(
          backgroundColor: primary ? kAccent : Colors.white10,
          foregroundColor: primary ? kOnAccent : Colors.white,
          elevation: primary ? 12 : 0,
          shadowColor: kAccent,
          side: primary ? null : BorderSide(color: Color(0x997DD3FC)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: IconButton.filledTonal(
                tooltip: tr('العربية', 'English'),
                icon: Icon(Icons.language),
                onPressed: toggleLanguage,
              ),
            ),
            SizedBox(height: 14),
            AspectRatio(
              aspectRatio: 1,
              child: Glass(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    children: [
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: Color(0x2938BDF8),
                          borderRadius: BorderRadius.all(Radius.circular(40)),
                          border: Border.fromBorderSide(
                              BorderSide(color: Color(0x737DD3FC))),
                          boxShadow: [
                            BoxShadow(color: Color(0x4D38BDF8), blurRadius: 48),
                          ],
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(30),
                          child: Icon(Icons.qr_code_scanner,
                              size: 80, color: Color(0xFFE0F2FE)),
                        ),
                      ),
                      SizedBox(height: 20),
                      Text('MadeWhere',
                          style: TextStyle(
                              fontSize: 44, fontWeight: FontWeight.bold)),
                      Text(tr('Scan products to discover their origin',
                              'امسح المنتجات لتعرف منشأها'),
                          style: TextStyle(color: kMuted)),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 14),
            _tile(Icons.qr_code_scanner, tr('Start Scanning', 'ابدأ المسح'), onScan, true),
            SizedBox(height: 14),
            _tile(Icons.keyboard, tr('Enter Manually', 'إدخال يدوي'), onManual, false),
          ],
        ),
      ),
    );
  }
}
