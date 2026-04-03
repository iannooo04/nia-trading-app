import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../theme/app_theme.dart';

class BotListSection extends StatefulWidget {
  const BotListSection({super.key});

  @override
  State<BotListSection> createState() => BotListSectionState();
}

class BotListSectionState extends State<BotListSection> {
  int? _selectedBotIndex;

  final List<Map<String, dynamic>> _bots = [
    {
      'title': 'ETH/USDT ${'auto.str_aggressive'.tr()}',
      'pair': 'ETH/USDT',
      'mode': 'MULTI',
      'isRunning': false,
    },
    {
      'title': 'XRP/USDT ${'auto.str_aggressive'.tr()}',
      'pair': 'XRP/USDT',
      'mode': 'MULTI',
      'isRunning': false,
    }
  ];

  void addBot(Map<String, dynamic> bot) {
    setState(() {
      _bots.insert(0, bot);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const cyanColor = Color(0xFF00E5FF);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_selectedBotIndex != null)
          _buildBotStatusDashboard(theme, cyanColor),

        Container(
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.storage, color: cyanColor, size: 20),
                        const SizedBox(width: 8),
                        Text('auto.bot_list'.tr(), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: cyanColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text('2 BOTS', style: theme.textTheme.labelSmall?.copyWith(color: cyanColor, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: theme.colorScheme.outline.withOpacity(0.1)),
              
              // List Sub-header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1b2120),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text('auto.total_bots'.tr(namedArgs: {'count': _bots.length.toString()}), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                    ),
                    Row(
                      children: [
                        if (_selectedBotIndex != null) ...[
                          GestureDetector(
                            onTap: () {
                              if (_selectedBotIndex != null && _selectedBotIndex! < _bots.length) {
                                setState(() {
                                  _bots.removeAt(_selectedBotIndex!);
                                  _selectedBotIndex = null;
                                });
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.redAccent.withOpacity(0.5)),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.delete_outline, color: Colors.redAccent, size: 14),
                                  const SizedBox(width: 4),
                                  Text('auto.delete'.tr(), style: theme.textTheme.labelMedium?.copyWith(color: Colors.redAccent)),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                        ],
                        Icon(Icons.refresh, size: 18, color: theme.colorScheme.onSurfaceVariant),
                      ],
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: theme.colorScheme.outline.withOpacity(0.1)),

              // Bot Items
              if (_bots.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Center(
                    child: Text('auto.no_bots'.tr(), style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _bots.length,
                  separatorBuilder: (context, index) => Divider(height: 1, color: theme.colorScheme.outline.withOpacity(0.1)),
                  itemBuilder: (context, index) {
                    final bot = _bots[index];
                    return _buildBotItem(
                      theme: theme,
                      title: bot['title'],
                      pair: bot['pair'],
                      mode: bot['mode'],
                      isRunning: bot['isRunning'],
                      cyanColor: cyanColor,
                      isSelected: _selectedBotIndex == index,
                      onTap: () => setState(() => _selectedBotIndex = _selectedBotIndex == index ? null : index),
                      onPlayToggle: () {
                        setState(() {
                          _bots[index]['isRunning'] = !_bots[index]['isRunning'];
                        });
                        
                        if (_bots[index]['isRunning']) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: const Color(0xFF00E5FF),
                              padding: const EdgeInsets.all(16),
                              content: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text('auto.start'.tr(), style: theme.textTheme.titleSmall?.copyWith(color: Colors.black, fontWeight: FontWeight.bold)),
                                        const SizedBox(height: 4),
                                        Text('auto.bot_start_req'.tr(), style: theme.textTheme.bodySmall?.copyWith(color: Colors.black87)),
                                      ],
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => ScaffoldMessenger.of(context).hideCurrentSnackBar(),
                                    child: const Icon(Icons.close, color: Colors.black, size: 16),
                                  ),
                                ],
                              ),
                              behavior: SnackBarBehavior.floating,
                              margin: EdgeInsets.only(
                                bottom: 24,
                                left: MediaQuery.of(context).size.width > 600 ? MediaQuery.of(context).size.width - 320 : 16,
                                right: 16,
                              ),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              duration: const Duration(seconds: 3),
                            ),
                          );
                        }
                      },
                    );
                  },
                ),
              
              const SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBotStatusDashboard(ThemeData theme, Color cyanColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(Icons.account_balance_wallet_outlined, color: Colors.purpleAccent, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Bot Status Dashboard', 
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, fontSize: 18),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: cyanColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    Icon(Icons.sync, color: cyanColor, size: 14),
                    const SizedBox(width: 4),
                    Text('SYNCED', style: theme.textTheme.labelSmall?.copyWith(color: cyanColor, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 32),
            decoration: BoxDecoration(
              color: const Color(0xFF1b2120),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: theme.colorScheme.outline.withOpacity(0.1),
              ), // Note: Using regular border instead of dashed for simplicity, can use dashed package if needed
            ),
            child: Center(
              child: Text(
                'No balances found. Is the bot running?',
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildBotItem({
    required ThemeData theme,
    required String title,
    required String pair,
    required String mode,
    required bool isRunning,
    required Color cyanColor,
    required bool isSelected,
    required VoidCallback onTap,
    required VoidCallback onPlayToggle,
  }) {
    final String statusText = isRunning ? 'auto.running'.tr() : 'auto.stopped'.tr();
    final Color statusColor = isRunning ? const Color(0xFF00E5FF) : theme.colorScheme.onSurfaceVariant;
    final Color statusBorderColor = isRunning ? const Color(0xFF00E5FF).withOpacity(0.3) : theme.colorScheme.outline.withOpacity(0.1);
    final Color statusBgColor = isRunning ? const Color(0xFF00E5FF).withOpacity(0.1) : const Color(0xFF1b2120);

    final IconData playIconData = isRunning ? Icons.square : Icons.play_arrow_outlined;
    final Color playColor = isRunning ? Colors.redAccent : cyanColor;
    final Color playBorderColor = isRunning ? Colors.redAccent.withOpacity(0.3) : cyanColor.withOpacity(0.3);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF182a2f) : Colors.transparent,
          border: isSelected ? Border(left: BorderSide(color: cyanColor, width: 4)) : null,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Icon Box
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF1b2120),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: theme.colorScheme.outline.withOpacity(0.05)),
              ),
              child: Icon(Icons.memory, color: theme.colorScheme.onSurfaceVariant, size: 24),
            ),
            const SizedBox(width: 16),
            
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          title, 
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: isSelected ? cyanColor : theme.colorScheme.onSurface,
                          )
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: statusBgColor,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: statusBorderColor),
                        ),
                        child: Text(statusText, style: theme.textTheme.labelSmall?.copyWith(fontSize: 10, color: statusColor)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(mode, style: theme.textTheme.labelSmall?.copyWith(fontSize: 10, color: theme.colorScheme.onSurfaceVariant, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 8),
                      Text(pair, style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
            
            // Play Button
            GestureDetector(
              onTap: onPlayToggle,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: playBorderColor),
                ),
                child: Icon(playIconData, color: playColor, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
