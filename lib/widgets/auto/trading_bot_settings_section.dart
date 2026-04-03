import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../theme/app_theme.dart';

class TradingBotSettingsSection extends StatefulWidget {
  final Function(Map<String, dynamic>)? onSave;

  const TradingBotSettingsSection({super.key, this.onSave});

  @override
  State<TradingBotSettingsSection> createState() => _TradingBotSettingsSectionState();
}

class _TradingBotSettingsSectionState extends State<TradingBotSettingsSection> {
  bool _isSingleMode = true;
  
  final TextEditingController _botNameController = TextEditingController();

  List<Map<String, dynamic>> _primaryExchanges = [];
  List<Map<String, dynamic>> _secondaryExchanges = [];

  String? _symbol;
  final List<String> _symbolOptions = [
    'BNB_USDT',
    'BTC_USDT',
    'DOGE_USDT',
    'ETH_USDT',
    'SOL_USDT',
    'SUI_USDT',
    'XRP_USDT',
  ];

  @override
  void dispose() {
    _botNameController.dispose();
    super.dispose();
  }

  String? _strategy;
  final List<String> _strategyOptions = [
    'auto.str_aggressive'.tr(),
    'auto.str_defensive'.tr(),
    'auto.str_balanced'.tr(),
  ];

  String? _exchange;
  final List<String> _exchangeOptions = [
    'Realbit (REALBIT)',
    'WebSea (WEBSEA)',
  ];

  String? _marketType = 'SPOT';
  final List<String> _marketTypeOptions = [
    'SPOT',
    'FUTURES',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const cyanColor = Color(0xFF00E5FF);

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
      ),
      padding: const EdgeInsets.all(16), // Reduced from 24
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: cyanColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.memory, color: cyanColor, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('auto.settings_title'.tr(), style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text('auto.settings_desc'.tr(), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Divider(color: theme.colorScheme.outline.withOpacity(0.1)),
          const SizedBox(height: 24),

          // First Settings Stack
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildFieldColumn(theme, 'auto.symbol'.tr(), 
                _buildInteractiveDropdown(theme, 'auto.symbol_select'.tr(), _symbol, _symbolOptions, (val) {
                  setState(() {
                    _symbol = val;
                    _botNameController.text = val;
                  });
                })
              ),
              const SizedBox(height: 16),
              _buildFieldColumn(theme, 'auto.bot_name'.tr(), 
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextField(theme, 'auto.bot_name_hint'.tr(), controller: _botNameController),
                    const SizedBox(height: 8),
                    Text('auto.bot_name_tip'.tr(), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                  ],
                )
              ),
              const SizedBox(height: 16),
              _buildFieldColumn(theme, 'auto.strategy'.tr(), 
                _buildInteractiveDropdown(theme, 'auto.strategy_select'.tr(), _strategy, _strategyOptions, (val) => setState(() => _strategy = val))
              ),
            ],
          ),
          const SizedBox(height: 24),
          Divider(color: theme.colorScheme.outline.withOpacity(0.1)),
          const SizedBox(height: 24),

          _buildFieldColumn(theme, 'auto.exec_mode'.tr(), 
            Row(
              children: [
                Expanded(child: _buildModeToggleButton(theme, 'auto.single_mode'.tr(), true, cyanColor)),
                const SizedBox(width: 16),
                Expanded(child: _buildModeToggleButton(theme, 'auto.multi_mode'.tr(), false, cyanColor)),
              ],
            )
          ),
          const SizedBox(height: 24),

          // Dynamic Settings Stack (Single/Multi Mode)
          if (_isSingleMode)
            Row(
              children: [
                Expanded(
                  child: _buildFieldColumn(theme, 'auto.exchange_market'.tr(), 
                    _buildInteractiveDropdown(theme, 'auto.select'.tr(), _exchange, _exchangeOptions, (val) => setState(() => _exchange = val))
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: _buildFieldColumn(theme, 'auto.market_type'.tr(), 
                    _buildInteractiveDropdown(theme, 'auto.select'.tr(), _marketType, _marketTypeOptions, (val) => setState(() => _marketType = val))
                  ),
                ),
              ],
            )
          else
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 500;
                final primaryCard = _buildMultiModeExchangeCard(
                  theme: theme,
                  cyanColor: cyanColor,
                  title: 'auto.upper_exchange'.tr(),
                  dotColor: cyanColor,
                  items: _primaryExchanges,
                  onAdd: () => setState(() => _primaryExchanges.add({
                    'id': DateTime.now().millisecondsSinceEpoch,
                    'exchange': null,
                    'market': null,
                    'bps': '100',
                    'isActive': true,
                  })),
                  onRemove: (id) => setState(() => _primaryExchanges.removeWhere((e) => e['id'] == id)),
                  onUpdate: (id, key, val) => setState(() {
                    final item = _primaryExchanges.firstWhere((e) => e['id'] == id);
                    item[key] = val;
                  }),
                );
                final secondaryCard = _buildMultiModeExchangeCard(
                  theme: theme,
                  cyanColor: cyanColor,
                  title: 'auto.lower_exchange'.tr(),
                  dotColor: const Color(0xFFb388ff),
                  items: _secondaryExchanges,
                  onAdd: () => setState(() => _secondaryExchanges.add({
                    'id': DateTime.now().millisecondsSinceEpoch,
                    'exchange': null,
                    'market': null,
                    'bps': '100',
                    'isActive': true,
                  })),
                  onRemove: (id) => setState(() => _secondaryExchanges.removeWhere((e) => e['id'] == id)),
                  onUpdate: (id, key, val) => setState(() {
                    final item = _secondaryExchanges.firstWhere((e) => e['id'] == id);
                    item[key] = val;
                  }),
                );
                
                if (isWide) {
                  return Row(
                    children: [
                      Expanded(child: primaryCard),
                      const SizedBox(width: 16),
                      Expanded(child: secondaryCard),
                    ],
                  );
                } else {
                  return Column(
                     children: [
                        primaryCard,
                        const SizedBox(height: 16),
                        secondaryCard,
                     ]
                  );
                }
              }
            ),
          
          const SizedBox(height: 32),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton.icon(
              onPressed: () {
                if (widget.onSave != null) {
                  // Compile the bot data from current UI state
                  final String title = _botNameController.text.isNotEmpty 
                      ? _botNameController.text 
                      : (_symbol ?? 'auto.new_bot'.tr());
                      
                  String pair = _symbol ?? 'auto.not_selected'.tr();
                  // If strategy is set, append it to the title like "BTC/USDT 공격형"
                  final String displayTitle = _strategy != null 
                      ? '$title ${_strategy!.split(' ').first}' 
                      : title;

                  widget.onSave!({
                    'title': displayTitle,
                    'pair': pair.replaceAll('_', '/'),
                    'mode': _isSingleMode ? 'SINGLE' : 'MULTI',
                    'isRunning': false,
                  });
                  
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('auto.bot_created'.tr()),
                      backgroundColor: Colors.green,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              },
              icon: const Icon(Icons.download, color: Colors.black, size: 18),
              label: Text('auto.save_settings'.tr(), style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: cyanColor,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildFieldColumn(ThemeData theme, String label, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        child,
      ],
    );
  }

  Widget _buildTextField(ThemeData theme, String hint, {TextEditingController? controller}) {
    return TextField(
      controller: controller,
      style: theme.textTheme.bodyMedium,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5)),
        filled: true,
        fillColor: const Color(0xFF1b2120),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: theme.colorScheme.outline.withOpacity(0.1)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: theme.colorScheme.outline.withOpacity(0.1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: theme.colorScheme.primary.withOpacity(0.5)),
        ),
      ),
    );
  }

  Widget _buildModeToggleButton(ThemeData theme, String title, bool isSingle, Color cyanColor) {
    final isSelected = _isSingleMode == isSingle;
    return GestureDetector(
      onTap: () => setState(() => _isSingleMode = isSingle),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? cyanColor : const Color(0xFF171d1c),
          borderRadius: BorderRadius.circular(8),
          border: isSelected ? null : Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
        ),
        child: Text(
          title,
          style: theme.textTheme.labelMedium?.copyWith(
            color: isSelected ? Colors.black : theme.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildInteractiveDropdown(
    ThemeData theme,
    String hint,
    String? currentValue,
    List<String> options,
    Function(String) onSelected,
  ) {
    return PopupMenuButton<String>(
      onSelected: (val) {
        FocusManager.instance.primaryFocus?.unfocus();
        onSelected(val);
      },
      color: const Color(0xFF1b2120),
      offset: const Offset(0, 50),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: theme.colorScheme.outline.withOpacity(0.1)),
      ),
      itemBuilder: (context) {
        return options.map((option) {
          return PopupMenuItem(
            value: option,
            child: Text(
              option,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: currentValue == option ? theme.colorScheme.primary : theme.colorScheme.onSurface,
              ),
            ),
          );
        }).toList();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF1b2120),
          border: Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                currentValue ?? hint,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: currentValue == null ? theme.colorScheme.onSurfaceVariant.withOpacity(0.5) : theme.colorScheme.onSurface,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(Icons.unfold_more, size: 16, color: theme.colorScheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }

  Widget _buildMultiModeExchangeCard({
    required ThemeData theme,
    required Color cyanColor,
    required String title,
    required Color dotColor,
    required List<Map<String, dynamic>> items,
    required VoidCallback onAdd,
    required Function(int) onRemove,
    required Function(int, String, dynamic) onUpdate,
  }) {
    return Container(
      padding: const EdgeInsets.all(12), // Reduced from 20
      decoration: BoxDecoration(
        color: const Color(0xFF171d1c),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 8),
                  Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                ],
              ),
              GestureDetector(
                onTap: onAdd,
                child: Row(
                  children: [
                    Icon(Icons.add, color: cyanColor, size: 16),
                    const SizedBox(width: 4),
                    Text('auto.add_exchange'.tr(), style: theme.textTheme.labelMedium?.copyWith(color: cyanColor, fontWeight: FontWeight.bold)),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 24),
          if (items.isEmpty) ...[
            const SizedBox(height: 8),
            const Icon(Icons.layers_outlined, color: Colors.white24, size: 36),
            const SizedBox(height: 16),
            Text(
              'auto.no_exchange_added'.tr(),
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
          ] else ...[
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = items[index];
                return Container(
                  key: ValueKey('exchange_item_${item['id']}'),
                  child: _buildExchangeItem(
                    theme, 
                    cyanColor, 
                    item,
                    () => onRemove(item['id']),
                    (val) => onUpdate(item['id'], 'exchange', val),
                    (val) => onUpdate(item['id'], 'market', val),
                  ),
                );
              },
            ),
          ]
        ],
      ),
    );
  }

  Widget _buildExchangeItem(
    ThemeData theme, 
    Color cyanColor, 
    Map<String, dynamic> item, 
    VoidCallback onRemove,
    Function(String) onExchangeChanged,
    Function(String) onMarketChanged,
  ) {
    return Container(
      padding: const EdgeInsets.all(12), // Reduced from 16
      decoration: BoxDecoration(
        color: const Color(0xFF1b2120),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                flex: 3,
                child: _buildFieldColumn(theme, 'auto.exchange'.tr(), 
                  _buildInteractiveDropdown(theme, '-', item['exchange'], _exchangeOptions, onExchangeChanged)
                ),
              ),
              const SizedBox(width: 8), // Reduced gap
              Expanded(
                child: _buildFieldColumn(theme, 'auto.market'.tr(), 
                  _buildInteractiveDropdown(theme, '-', item['market'], _marketTypeOptions, onMarketChanged)
                ),
              ),
            ],
          ),
          const SizedBox(height: 12), // Reduced gap
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                flex: 2,
                child: _buildFieldColumn(theme, 'auto.allocation'.tr(), 
                  Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1b2120),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            initialValue: item['bps']?.toString() ?? '100',
                            style: theme.textTheme.bodyMedium,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(horizontal: 16),
                              border: InputBorder.none,
                            ),
                            onChanged: (val) {
                                // Save locally but don't setState on every keystroke to avoid jank if needed, 
                                // or callback to parent. We'll simply let it sit.
                            },
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.outline.withOpacity(0.05),
                            border: Border(left: BorderSide(color: theme.colorScheme.outline.withOpacity(0.1))),
                          ),
                          child: Text('bps', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                        ),
                      ],
                    ),
                  )
                ),
              ),
              const SizedBox(width: 8), // Reduced gap
              Container(
                height: 48,
                alignment: Alignment.center,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('auto.active'.tr(), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                    const SizedBox(width: 4),
                    Switch(
                      value: true,
                      onChanged: (val) {},
                      activeColor: cyanColor,
                      activeTrackColor: cyanColor.withOpacity(0.2),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: onRemove,
                      child: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                    ),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
