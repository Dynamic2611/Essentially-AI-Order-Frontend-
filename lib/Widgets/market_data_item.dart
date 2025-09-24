import 'package:flutter/material.dart';

class MarketDataItem extends StatelessWidget {
  final String title;
  final String value;
  final Color valueColor;

  const MarketDataItem({
    super.key,
    required this.title,
    required this.value,
    this.valueColor = Colors.green,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Responsive text sizes
    final titleFontSize = screenWidth < 360 ? 12.0 : 14.0;
    final valueFontSize = screenWidth < 360 ? 12.0 : 14.0;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.all(6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: screenWidth < 360 ? 6 : 8,
          horizontal: screenWidth < 360 ? 4 : 6,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.black87,
                fontSize: titleFontSize,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                color: valueColor,
                fontWeight: FontWeight.bold,
                fontSize: valueFontSize,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
