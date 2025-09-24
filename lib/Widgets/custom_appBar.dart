import 'package:flutter/material.dart';

class OrdersAppBar extends StatelessWidget implements PreferredSizeWidget {
  const OrdersAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      leading: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Image.asset(
          'assets/landing-page-logo.png',
          fit: BoxFit.contain,
        ),
      ),
      title: Flexible(
        child: Text(
          "Open Orders",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: screenWidth < 360 ? 18 : 22, 
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () {},
          child: Container(
            height: screenWidth < 360 ? 28 : 34,
            width: screenWidth < 360 ? 28 : 34,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: Colors.grey.shade100,
              border: Border.all(
                width: 1,
                color: Colors.grey.shade400,
              ),
            ),
            child: const Icon(Icons.person, size: 20),
          ),
        ),
        const SizedBox(width: 8),
        PopupMenuButton(
          onSelected: (String result) {
            debugPrint('Selected: $result');
          },
          itemBuilder: (BuildContext context) {
            const options = [
              'MARKETWATCH',
              'EXCHANGE FILE',
              'PORTFOLIO',
              'FUNDS',
              'DOWNLOAD'
            ];
            return options.map((option) {
              return PopupMenuItem(
                value: option,
                child: Text(option),
              );
            }).toList();
          },
          child: const Icon(Icons.more_vert),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
