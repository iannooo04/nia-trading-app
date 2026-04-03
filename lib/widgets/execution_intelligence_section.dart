import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ExecutionIntelligenceSection extends StatelessWidget {
  const ExecutionIntelligenceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppTheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.psychology, color: theme.colorScheme.primary),
              ),
              const SizedBox(width: 16),
              Text('Execution Intelligence', style: theme.textTheme.titleLarge),
            ],
          ),
          const SizedBox(height: 32),
          
          // Risk Profile
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('RISK AGGRESSION PROFILE', style: theme.textTheme.labelSmall?.copyWith(fontSize: 12)),
              Text('75 / 100', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 6,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppTheme.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(3),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: 0.75,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6feee1), Color(0xFF4fd1c5)],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('CONSERVATIVE', style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5))),
              Text('AGGRESSIVE', style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5))),
            ],
          ),
          const SizedBox(height: 24),
          
          // Allocation & Drawdown
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 400;
              final children = [
                Expanded(
                  flex: isWide ? 1 : 0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('ASSET ALLOCATION', style: theme.textTheme.labelSmall?.copyWith(fontSize: 12)),
                      const SizedBox(height: 8),
                      const Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _Pill('BTC/USDT', isPrimary: true),
                          _Pill('ETH/USDT', isPrimary: true),
                          _Pill('+ Add Pair', isPrimary: false),
                        ],
                      ),
                    ],
                  ),
                ),
                if (isWide) const SizedBox(width: 24) else const SizedBox(height: 24),
                Expanded(
                  flex: isWide ? 1 : 0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('MAX DRAWDOWN', style: theme.textTheme.labelSmall?.copyWith(fontSize: 12)),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceContainerLowest,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text('4.5%'),
                      ),
                    ],
                  ),
                ),
              ];
              
              if (isWide) {
                return Row(crossAxisAlignment: CrossAxisAlignment.start, children: children);
              } else {
                return Column(crossAxisAlignment: CrossAxisAlignment.start, children: children);
              }
            },
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  final bool isPrimary;
  
  const _Pill(this.text, {required this.isPrimary});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isPrimary ? AppTheme.surfaceContainer : AppTheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isPrimary ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
