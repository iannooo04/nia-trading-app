import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../theme/app_theme.dart';

class ApiHistoryCard extends StatefulWidget {
  final List<Map<String, dynamic>> apis;
  final Function(Set<int>)? onDelete;

  const ApiHistoryCard({super.key, required this.apis, this.onDelete});

  @override
  State<ApiHistoryCard> createState() => _ApiHistoryCardState();
}

class _ApiHistoryCardState extends State<ApiHistoryCard> {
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
                    Icon(Icons.schedule, color: theme.colorScheme.primary, size: 20),
                    const SizedBox(width: 12),
                    Text('api.saved_history'.tr(), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
                Row(
                  children: [
                    if (_checkedIndices.isNotEmpty) ...[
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
                      const SizedBox(width: 16),
                    ],
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text('api.total'.tr() + ' ${widget.apis.length}', style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: 12)),
                    ),
                  ],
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
                  Expanded(flex: 3, child: Text('api.modified_time'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold))),
                  Expanded(flex: 3, child: Text('api.exchange'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold))),
                  Expanded(flex: 2, child: Text('UID', style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold))),
                  Expanded(flex: 2, child: Text('api.created_date'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold))),
                ],
              ),
            ),
          if (isDesktop) Divider(height: 1, color: theme.colorScheme.outline.withOpacity(0.1)),
          
          // Table Rows
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.apis.length,
            separatorBuilder: (context, index) => Divider(height: 1, color: theme.colorScheme.outline.withOpacity(0.05)),
            itemBuilder: (context, index) {
              final isSelected = _checkedIndices.contains(index);
              final item = widget.apis[index];
              final data = [
                item['date'] as String,
                item['exchange'] as String,
                item['exchangeBadge'] as String,
                item['uid'] as String,
                item['createdDate'] as String,
              ];

              if (isDesktop) {
                return Padding(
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
                        flex: 3,
                        child: Text(data[0], style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                      ),
                      Expanded(
                        flex: 3,
                        child: Row(
                          children: [
                            Text(data[1], style: const TextStyle(fontWeight: FontWeight.w500)),
                            const SizedBox(width: 4),
                            Text('(${data[2]})', style: TextStyle(color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5), fontSize: 12)),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(data[3], style: const TextStyle(fontWeight: FontWeight.w500)),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(data[4], style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                      ),
                    ],
                  ),
                );
              } else {
                // Mobile layout
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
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
                                Text('${data[1]} (${data[2]})', style: const TextStyle(fontWeight: FontWeight.w500)),
                                Text(data[3], style: const TextStyle(fontWeight: FontWeight.w500)),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(data[0], style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                          ],
                        ),
                      ),
                    ],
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
