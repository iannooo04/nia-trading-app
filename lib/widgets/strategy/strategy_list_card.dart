import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../theme/app_theme.dart';

class StrategyListCard extends StatefulWidget {
  final List<Map<String, dynamic>> strategies;
  final Function(Map<String, dynamic>)? onEdit;
  final Function(Set<int>)? onDelete;

  const StrategyListCard({super.key, required this.strategies, this.onEdit, this.onDelete});

  @override
  State<StrategyListCard> createState() => _StrategyListCardState();
}

class _StrategyListCardState extends State<StrategyListCard> {
  final Set<int> _checkedIndices = {};

  void _toggleCheck(int index) {
    setState(() {
      if (_checkedIndices.contains(index)) {
        _checkedIndices.remove(index);
      } else {
        _checkedIndices.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.of(context).size.width >= 768;

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text('strategy_v2.strategy_list'.tr(), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(width: 8),
                    Text('strategy_v2.total'.tr() + ' ${widget.strategies.length}', style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: 12)),
                  ],
                ),
                if (_checkedIndices.isNotEmpty)
                  InkWell(
                    onTap: () {
                      widget.onDelete?.call(_checkedIndices);
                      setState(() {
                        _checkedIndices.clear();
                      });
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.errorContainer.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: theme.colorScheme.error.withOpacity(0.5)),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.delete_outline, size: 16, color: theme.colorScheme.error),
                          const SizedBox(width: 4),
                          Text('strategy_v2.delete'.tr(), style: TextStyle(color: theme.colorScheme.error, fontWeight: FontWeight.bold, fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Divider(height: 1, color: theme.colorScheme.outline.withOpacity(0.1)),
          
          // Table Header
          if (isDesktop)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                children: [
                  const SizedBox(width: 40), // For radio button space
                  Expanded(flex: 2, child: Text('strategy_v2.modified_date'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold))),
                  Expanded(flex: 2, child: Text('strategy_v2.name'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold))),
                  Expanded(flex: 2, child: Text('strategy_v2.type'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold))),
                  Expanded(flex: 4, child: Text('strategy_v2.detail_settings'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold))),
                ],
              ),
            ),
          if (isDesktop) Divider(height: 1, color: theme.colorScheme.outline.withOpacity(0.1)),
          
          // Table Rows
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.strategies.length,
            separatorBuilder: (context, index) => Divider(height: 1, color: theme.colorScheme.outline.withOpacity(0.05)),
            itemBuilder: (context, index) {
              final isSelected = _checkedIndices.contains(index);
              final rawData = widget.strategies[index];
              final data = [
                rawData['date'] as String,
                rawData['name'] as String,
                rawData['typeBadge'] as String,
                rawData['desc'] as String,
              ];

              if (isDesktop) {
                return InkWell(
                  onTap: () {
                    widget.onEdit?.call(rawData);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 40,
                          child: GestureDetector(
                            onTap: () => _toggleCheck(index),
                            child: Icon(
                              isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
                              color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant.withOpacity(0.5),
                              size: 20,
                            ),
                          ),
                        ),
                      Expanded(
                        flex: 2,
                        child: Text(data[0], style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(data[1], style: const TextStyle(fontWeight: FontWeight.w800)),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppTheme.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(data[2], style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: 12, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 4,
                        child: Text(data[3], style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                      ),
                    ],
                  ),
                ),
              );
            } else {
                // Mobile Layout
                return InkWell(
                  onTap: () {
                    widget.onEdit?.call(rawData);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () => _toggleCheck(index),
                          child: Icon(
                            isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
                            color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant.withOpacity(0.5),
                            size: 20,
                          ),
                        ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(data[1], style: const TextStyle(fontWeight: FontWeight.w800)),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppTheme.surfaceContainerHighest,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(data[2], style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: 10, fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(data[0], style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                            const SizedBox(height: 8),
                            Text(data[3], style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
          },
        ),
        const SizedBox(height: 16),
        ],
      ),
    );
  }
}
