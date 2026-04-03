import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../theme/app_theme.dart';

class ExecutionLogsPanel extends StatelessWidget {
  const ExecutionLogsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const greenColor = Color(0xFF00C853);

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 20, offset: Offset(0, 10)),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(Icons.bolt, color: greenColor, size: 20),
              const SizedBox(width: 8),
              Text(
                'Execution Logs',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Divider(color: theme.colorScheme.outline.withOpacity(0.1)),
          const SizedBox(height: 32),
          
          // Empty State
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 80),
              child: Text(
                'manual.waiting'.tr(),
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
