import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class TradeLogsSection extends StatelessWidget {
  const TradeLogsSection({super.key});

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
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Recent Trade Logs', style: theme.textTheme.titleLarge?.copyWith(fontSize: 18, fontWeight: FontWeight.bold)),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: theme.colorScheme.primary,
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 0),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text('VIEW FULL LOGS', style: theme.textTheme.labelSmall?.copyWith(fontSize: 10, color: theme.colorScheme.primary)),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _LogItem(circleColor: theme.colorScheme.primary, text: 'Market Buy - 0.042 BTC', time: '14:02:11'),
          const SizedBox(height: 12),
          _LogItem(circleColor: theme.colorScheme.error, text: 'Limit Sell - 0.120 BTC', time: '13:58:45'),
        ],
      ),
    );
  }
}

class _LogItem extends StatelessWidget {
  final Color circleColor;
  final String text;
  final String time;

  const _LogItem({required this.circleColor, required this.text, required this.time});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer.withOpacity(0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(width: 8, height: 8, decoration: BoxDecoration(color: circleColor, shape: BoxShape.circle)),
              const SizedBox(width: 12),
              Text(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            ],
          ),
          Text(time, style: theme.textTheme.labelSmall?.copyWith(fontSize: 12)),
        ],
      ),
    );
  }
}
