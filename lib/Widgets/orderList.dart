import 'package:flutter/material.dart';

class OrderList extends StatelessWidget {
  final List<Map<String, String>> orders;
  const OrderList({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: orders.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) => ExpandableOrderCard(order: orders[index]),
    );
  }
}

class ExpandableOrderCard extends StatefulWidget {
  final Map<String, String> order;
  const ExpandableOrderCard({super.key, required this.order});

  @override
  State<ExpandableOrderCard> createState() => _ExpandableOrderCardState();
}

class _ExpandableOrderCardState extends State<ExpandableOrderCard> {
  bool _isExpanded = false;

  void _toggleExpanded() {
    setState(() => _isExpanded = !_isExpanded);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final side = widget.order['side']!;
    final isBuy = side == 'Buy';

    final baseTitleSize = screenWidth < 360 ? 15.0 : 17.0;
    final baseDetailSize = screenWidth < 360 ? 12.0 : 14.0;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: _toggleExpanded,
      child: Card(
        elevation: 3,
        margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          padding: EdgeInsets.all(screenWidth * 0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      widget.order['ticker']!,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: baseTitleSize,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(_isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                      color: Colors.grey,
                    ),
                    onPressed: _toggleExpanded,
                  ),
                ],
              ),

              AnimatedCrossFade(
                duration: const Duration(milliseconds: 300),
                crossFadeState: _isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                firstChild: const SizedBox.shrink(),
                secondChild: Column(
                  children: [
                    const Divider(),
                    DetailRow(label: 'Time',value: widget.order['time']!,fontSize: baseDetailSize),
                    DetailRow(label: 'Client',value: widget.order['client']!,fontSize: baseDetailSize),
                    DetailRow(label: 'Side',value: side,color: isBuy ? Colors.green[600] : Colors.red[600],fontSize: baseDetailSize,),
                    DetailRow(label: 'Product',value: widget.order['product']!,fontSize: baseDetailSize),
                    DetailRow(label: 'Qty',value: widget.order['qty']!,fontSize: baseDetailSize),
                    DetailRow(label: 'Price',value: "₹${widget.order['price']}",fontSize: baseDetailSize),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;
  final double fontSize;
  const DetailRow({
    super.key,
    required this.label,
    required this.value,
    this.color,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                color: Colors.black,
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Flexible(
            child: Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: fontSize,
                color: color ?? Colors.black,
              ),
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
