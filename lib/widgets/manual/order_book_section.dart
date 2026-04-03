import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class OrderBookSection extends StatelessWidget {
  const OrderBookSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Order Book', style: theme.textTheme.titleLarge?.copyWith(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          
          // Header
          Container(
            padding: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(border: Border(bottom: BorderSide(color: theme.colorScheme.outline.withOpacity(0.1)))),
            child: Row(
              children: [
                Expanded(child: Text('PRICE', style: theme.textTheme.labelSmall?.copyWith(fontSize: 10))),
                Expanded(child: Text('AMOUNT', textAlign: TextAlign.right, style: theme.textTheme.labelSmall?.copyWith(fontSize: 10))),
                Expanded(child: Text('TOTAL', textAlign: TextAlign.right, style: theme.textTheme.labelSmall?.copyWith(fontSize: 10))),
              ],
            ),
          ),
          const SizedBox(height: 8),
          
          // Sells
          const _OrderRow(price: '64,312.00', amount: '0.412', total: '26.5k', isSell: true, depth: 0.65),
          const _OrderRow(price: '64,305.50', amount: '0.115', total: '7.4k', isSell: true, depth: 0.32),
          const _OrderRow(price: '64,298.10', amount: '1.820', total: '117k', isSell: true, depth: 0.85),
          
          // Mid Price
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            margin: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              border: Border.symmetric(horizontal: BorderSide(color: theme.colorScheme.outline.withOpacity(0.1))),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('64,281.50', style: theme.textTheme.headlineSmall?.copyWith(fontSize: 20, color: theme.colorScheme.primary, fontWeight: FontWeight.bold)),
                const SizedBox(width: 8),
                Icon(Icons.trending_up, color: theme.colorScheme.primary, size: 16),
              ],
            ),
          ),
          
          // Buys
          const _OrderRow(price: '64,275.00', amount: '0.240', total: '15.4k', isSell: false, depth: 0.45),
          const _OrderRow(price: '64,270.20', amount: '0.910', total: '58.5k', isSell: false, depth: 0.72),
          const _OrderRow(price: '64,265.00', amount: '0.055', total: '3.5k', isSell: false, depth: 0.20),
        ],
      ),
    );
  }
}

class _OrderRow extends StatelessWidget {
  final String price;
  final String amount;
  final String total;
  final bool isSell;
  final double depth;

  const _OrderRow({required this.price, required this.amount, required this.total, required this.isSell, required this.depth});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = isSell ? theme.colorScheme.error : theme.colorScheme.primary;
    
    return Stack(
      children: [
        // Depth Bar
        Positioned.fill(
          child: FractionallySizedBox(
            alignment: Alignment.centerRight,
            widthFactor: depth,
            child: Container(color: color.withOpacity(0.15)),
          ),
        ),
        // Text Content
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Expanded(child: Text(price, style: theme.textTheme.bodySmall?.copyWith(color: color, fontSize: 12))),
              Expanded(child: Text(amount, textAlign: TextAlign.right, style: theme.textTheme.bodySmall?.copyWith(fontSize: 12))),
              Expanded(child: Text(total, textAlign: TextAlign.right, style: theme.textTheme.bodySmall?.copyWith(fontSize: 12))),
            ],
          ),
        ),
      ],
    );
  }
}
