import 'package:flutter/material.dart';
import 'Widgets/custom_appBar.dart';
import 'Widgets/market_data_grid.dart';
import 'Widgets/orderList.dart';
import 'Widgets/pagination_controller.dart';
import 'Widgets/searchAndFilterSection.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  final List<Map<String, String>> _orders = [
    {
      'time': '08:14:31',
      'client': 'AAA001',
      'ticker': 'RELIANCE (l)',
      'side': 'Buy',
      'product': 'CNC',
      'qty': '50/100',
      'price': '250.50'
    },
    {
      'time': '08:14:31',
      'client': 'AAA003',
      'ticker': 'MRF',
      'side': 'Buy',
      'product': 'NRML',
      'qty': '10/20',
      'price': '2,700.00'
    },
    {
      'time': '08:14:31',
      'client': 'AAA002',
      'ticker': 'ASIANPAINT (l)',
      'side': 'Buy',
      'product': 'NRML',
      'qty': '10/30',
      'price': '1,500.60'
    },
    {
      'time': '08:14:31',
      'client': 'AAA002',
      'ticker': 'TATAINVEST',
      'side': 'Sell',
      'product': 'INTRADAY',
      'qty': '10/10',
      'price': '2,300.10'
    },
  ];

  List<Map<String, dynamic>> marketData = [
    {"title": "SINGORIA", "value": "0.00", "valueColor": Colors.red},
    {"title": "NIFTY BANK", "value": "52323.30"},
    {"title": "NIFTY FIN SERVICE", "value": "25255.00"},
    {"title": "RELCHEMQ", "value": "162.73", "valueColor": Colors.red}
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: const OrdersAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth < 360 ? 8 : 12,
          vertical: 12,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SearchAndFilterSection(),
            const SizedBox(height: 16),
            
            MarketDataGrid(
              marketData: marketData,
              crossAxisCount: screenWidth < 360 ? 1 : 2,
            ),
            const SizedBox(height: 8),
            OrderList(orders: _orders),
            const SizedBox(height: 12),
            const PaginationControls(),
          ],
        ),
      ),
    );
  }
}
