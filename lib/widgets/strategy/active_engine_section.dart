import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../theme/app_theme.dart';

class ActiveEngineSection extends StatelessWidget {
  const ActiveEngineSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('strategy.active_engine'.tr(), style: theme.textTheme.headlineSmall?.copyWith(fontSize: 24, fontWeight: FontWeight.w800)),
                Text('strategy.available_bots'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontSize: 10, letterSpacing: 2.0)),
              ],
            ),
          ],
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 600) {
              return const Row(
                children: [
                  Expanded(child: _BotCard(title: 'Grid Master', desc: 'High-frequency range trading algorithm.', icon: Icons.grid_view, isActive: true)),
                  SizedBox(width: 16),
                  Expanded(child: _BotCard(title: 'Trend Follower', desc: 'Momentum-based directional execution.', icon: Icons.trending_up, isActive: false)),
                  SizedBox(width: 16),
                  Expanded(child: _BotCard(title: 'Arbitrage', desc: 'Cross-exchange pricing disparity bot.', icon: Icons.swap_horiz, isActive: false)),
                ],
              );
            } else {
              return const Column(
                children: [
                  _BotCard(title: 'Grid Master', desc: 'High-frequency range trading algorithm.', icon: Icons.grid_view, isActive: true),
                  SizedBox(height: 16),
                  _BotCard(title: 'Trend Follower', desc: 'Momentum-based directional execution.', icon: Icons.trending_up, isActive: false),
                  SizedBox(height: 16),
                  _BotCard(title: 'Arbitrage', desc: 'Cross-exchange pricing disparity bot.', icon: Icons.swap_horiz, isActive: false),
                ],
              );
            }
          },
        ),
      ],
    );
  }
}

class _BotCard extends StatelessWidget {
  final String title;
  final String desc;
  final IconData icon;
  final bool isActive;

  const _BotCard({required this.title, required this.desc, required this.icon, required this.isActive});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isActive ? AppTheme.surfaceContainerHigh : AppTheme.surfaceContainer,
        borderRadius: BorderRadius.circular(8),
        border: isActive ? const Border(left: BorderSide(color: AppTheme.primary, width: 2)) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: isActive ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant),
              if (isActive)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2)),
                  ),
                  child: Text('strategy.selected'.tr(), style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(
            desc,
            style: theme.textTheme.labelSmall?.copyWith(fontSize: 12, height: 1.5, letterSpacing: 0, fontWeight: FontWeight.normal),
          ),
        ],
      ),
    );
  }
}
