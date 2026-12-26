import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../core/lang.dart';

class ScannerSheet extends StatefulWidget {
  const ScannerSheet({super.key});

  @override
  State<ScannerSheet> createState() => _ScannerSheetState();
}

class _ScannerSheetState extends State<ScannerSheet> {
  final _controller = MobileScannerController();
  var _done = false;

  void _onDetect(BarcodeCapture capture) {
    if (_done || capture.barcodes.isEmpty) return;
    final value = capture.barcodes.first.rawValue;
    if (value == null || value.isEmpty) return;
    _done = true;
    Navigator.of(context).pop(value);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(tr('Point the camera at the barcode',
              'وجّه الكاميرا نحو الباركود'),
              style: TextStyle(fontSize: 20)),
          SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: SizedBox(
              height: 270,
              width: double.infinity,
              child: MobileScanner(
                controller: _controller,
                onDetect: _onDetect,
              ),
            ),
          ),
          SizedBox(height: 12),
          IconButton(
            tooltip: tr('Flash', 'الفلاش'),
            icon: Icon(Icons.flash_on),
            onPressed: _controller.toggleTorch,
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(tr('Cancel', 'إلغاء')),
          ),
        ],
      ),
    );
  }
}
