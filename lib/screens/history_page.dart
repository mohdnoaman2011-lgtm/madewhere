import 'package:flutter/material.dart';

import '../core/history.dart';
import '../core/lang.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<String>>(
      valueListenable: history,
      builder: (context, codes, _) {
        if (codes.isEmpty) {
          return Center(child: Text(tr('Scan a product to see it here', 'امسح منتجًا ليظهر هنا')));
        }
        return Column(
          children: [
            TextButton.icon(
              onPressed: clearHistory,
              icon: Icon(Icons.delete_outline),
              label: Text(tr('Clear history', 'مسح السجل')),
            ),
            Expanded(
              child: ListView.separated(
          padding: EdgeInsets.all(20),
          itemCount: codes.length,
          separatorBuilder: (_, __) => SizedBox(height: 12),
          itemBuilder: (context, i) => Material(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(20),
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              title: Text(codes[i],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textDirection: TextDirection.ltr),
              onTap: () => openResult(context, codes[i]),
            ),
          ),
        ),
            ),
          ],
        );
      },
    );
  }
}
