import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class AssetHeaderSection extends StatelessWidget {
  const AssetHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(24),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 24,
        runSpacing: 24,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: AppTheme.surfaceContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.currency_bitcoin, color: theme.colorScheme.primary, size: 28),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('BTC / USDT', style: theme.textTheme.headlineSmall?.copyWith(fontSize: 24, fontWeight: FontWeight.w800)),
                  Text('Bitcoin Spot', style: theme.textTheme.labelSmall?.copyWith(fontSize: 12)),
                ],
              ),
            ],
          ),
          Wrap(
            spacing: 32,
            runSpacing: 16,
            children: [
              const _StatColumn(label: 'Price', value: '64,281.50', isPrimary: true),
              const _StatColumn(label: '24h Change', value: '+4.28%', isPrimary: true),
              if (!isMobile) const _StatColumn(label: '24h Vol', value: '1.2B', isPrimary: false),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  final String label;
  final String value;
  final bool isPrimary;

  const _StatColumn({required this.label, required this.value, required this.isPrimary});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
        const SizedBox(height: 4),
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isPrimary ? theme.colorScheme.primary : theme.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
