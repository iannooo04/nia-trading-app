import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../theme/app_theme.dart';

class GuardrailsSection extends StatelessWidget {
  const GuardrailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Icon(Icons.shield_outlined, color: theme.colorScheme.primary, size: 28),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('strategy.guardrails'.tr(), style: theme.textTheme.titleLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.w800)),
                      Text('strategy.define_limits'.tr(), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                    ],
                  ),
                ],
              ),
              Icon(Icons.tune, color: theme.colorScheme.primary.withOpacity(0.4)),
            ],
          ),
          const SizedBox(height: 40),
          
          // Risk Slider
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('strategy.risk_appetite'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontSize: 10, fontWeight: FontWeight.bold)),
              Text('strategy.aggressive'.tr(), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.primary, fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 6,
                decoration: BoxDecoration(
                  color: AppTheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              FractionallySizedBox(
                widthFactor: 0.85,
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3),
                    gradient: LinearGradient(
                      colors: [theme.colorScheme.primary.withOpacity(0.4), theme.colorScheme.primary],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: -5,
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: 0.85,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppTheme.surface, width: 4),
                        boxShadow: [
                          BoxShadow(color: theme.colorScheme.primary.withOpacity(0.4), blurRadius: 8),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('strategy.conservative'.tr(), style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5))),
              Text('strategy.balanced'.tr(), style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5))),
              Text('strategy.hyper_growth'.tr(), style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5))),
            ],
          ),
          const SizedBox(height: 40),
          
          // Grid Inputs
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 400) {
                return const Column(
                  children: [
                    Row(
                      children: [
                        Expanded(child: _InputField(label: 'Take Profit (%)', value: '2.50', suffix: '%')),
                        SizedBox(width: 24),
                        Expanded(child: _InputField(label: 'Stop Loss (%)', value: '0.75', suffix: '%')),
                      ],
                    ),
                    SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(child: _InputField(label: 'Asset Allocation', value: '5,000.00', suffix: 'USDT')),
                        SizedBox(width: 24),
                        Expanded(child: _InputField(label: 'Max Open Trades', value: '12')),
                      ],
                    ),
                  ],
                );
              } else {
                return const Column(
                  children: [
                    _InputField(label: 'Take Profit (%)', value: '2.50', suffix: '%'),
                    SizedBox(height: 24),
                    _InputField(label: 'Stop Loss (%)', value: '0.75', suffix: '%'),
                    SizedBox(height: 24),
                    _InputField(label: 'Asset Allocation', value: '5,000.00', suffix: 'USDT'),
                    SizedBox(height: 24),
                    _InputField(label: 'Max Open Trades', value: '12'),
                  ],
                );
              }
            },
          ),
          const SizedBox(height: 32),
          
          // Action Button
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [theme.colorScheme.primary, AppTheme.primaryContainer],
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.play_arrow, color: theme.colorScheme.onPrimary),
                      const SizedBox(width: 12),
                      Text(
                        'Initiate Deployment',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final String label;
  final String value;
  final String? suffix;

  const _InputField({required this.label, required this.value, this.suffix});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.labelSmall?.copyWith(fontSize: 10, letterSpacing: 1.5)),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(value, style: const TextStyle(fontSize: 14)),
              if (suffix != null)
                Text(suffix!, style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant, fontWeight: suffix == 'USDT' ? FontWeight.bold : FontWeight.normal)),
            ],
          ),
        ),
      ],
    );
  }
}
