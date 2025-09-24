import 'package:flutter/material.dart';
import 'market_data_item.dart';

class MarketDataGrid extends StatelessWidget {
  final List<Map<String, dynamic>> marketData;
  final int crossAxisCount;

  const MarketDataGrid({
    super.key,
    required this.marketData,
    required this.crossAxisCount, 
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: 2.2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: marketData.length,
      itemBuilder: (context, index) {
        final item = marketData[index];
        return MarketDataItem(
          title: item['title']!,
          value: item['value']!,
          valueColor: item['valueColor'] ?? Colors.green,
        );
      },
    );
  }
}
