import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../theme/app_theme.dart';

class DirectOrderPanel extends StatefulWidget {
  const DirectOrderPanel({super.key});

  @override
  State<DirectOrderPanel> createState() => _DirectOrderPanelState();
}

class _DirectOrderPanelState extends State<DirectOrderPanel> {
  bool _isSingle = true;
  bool _isAsset = false;
  double _leverage = 10.0;
  
  String? _primaryAccount;
  String? _secondaryAccount;
  String? _symbol = 'BTC_USDT';

  // 등록된 API 거래소 목록
  final List<String> _accountOptions = [
    'Realbit (REALBIT)',
    'WebSea (WEBSEA)',
  ];

  // 종목 목록
  final List<String> _symbolOptions = [
    'BNB_USDT',
    'BTC_USDT',
    'DOGE_USDT',
    'ETH_USDT',
    'SOL_USDT',
    'SUI_USDT',
    'XRP_USDT',
  ];

  String? _marginMode;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _marginMode ??= 'manual.cross_margin'.tr();
  }
  final List<String> _marginOptions = [
    'manual.cross_margin'.tr(),
    'manual.isolated_margin'.tr(),
  ];

  late TextEditingController _leverageController;

  @override
  void initState() {
    super.initState();
    _leverageController = TextEditingController(text: _leverage.toInt().toString());
  }

  @override
  void dispose() {
    _leverageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const cyanColor = Color(0xFF00E5FF);
    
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
          // Header (Direct Order + Toggle)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.flash_on, color: Colors.orangeAccent, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Direct Order',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => setState(() => _isSingle = true),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: _isSingle ? cyanColor : Colors.transparent,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Single',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: _isSingle ? Colors.white : theme.colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => setState(() => _isSingle = false),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: !_isSingle ? const Color(0xFFE91E63) : Colors.transparent,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Multi (A/B)',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: !_isSingle ? Colors.white : theme.colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 24),

          // Primary Exchange 
          Row(
            children: [
              Icon(Icons.memory, color: cyanColor, size: 16),
              const SizedBox(width: 6),
              Text('manual.primary_exchange'.tr(), style: theme.textTheme.labelMedium?.copyWith(color: cyanColor, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          _buildInteractiveDropdown(theme, 'manual.select_account'.tr(), _primaryAccount, _accountOptions, (val) => setState(() => _primaryAccount = val)),
          const SizedBox(height: 16),

          if (!_isSingle) ...[
            Row(
              children: [
                const Icon(Icons.memory, color: Color(0xFFE91E63), size: 16),
                const SizedBox(width: 6),
                Text('manual.secondary_exchange'.tr(), style: theme.textTheme.labelMedium?.copyWith(color: const Color(0xFFE91E63), fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 8),
            _buildInteractiveDropdown(theme, 'manual.select_account'.tr(), _secondaryAccount, _accountOptions, (val) => setState(() => _secondaryAccount = val)),
            const SizedBox(height: 16),
          ],

          // Start Button
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: cyanColor,
              borderRadius: BorderRadius.circular(6),
            ),
            alignment: Alignment.center,
            child: Text(
              'manual.start_session'.tr(),
              style: theme.textTheme.titleSmall?.copyWith(color: Colors.black, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 24),

          // Symbol Select
          Text('manual.select_symbol'.tr(), style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 8),
          PopupMenuButton<String>(
            position: PopupMenuPosition.under,
            color: AppTheme.surfaceContainerHighest,
            offset: const Offset(0, 4),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            onSelected: (val) => setState(() => _symbol = val),
            itemBuilder: (context) => _symbolOptions.map((symbol) {
              final isSelected = symbol == _symbol;
              return PopupMenuItem<String>(
                value: symbol,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width, // Expand to take available width
                  child: Row(
                    children: [
                      SizedBox(
                        width: 24,
                        child: isSelected ? Icon(Icons.check, size: 18, color: theme.colorScheme.onSurface) : null,
                      ),
                      Text(
                        symbol,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: isSelected ? theme.colorScheme.onSurface : theme.colorScheme.onSurfaceVariant,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: theme.colorScheme.outline.withOpacity(0.2)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_symbol ?? 'manual.select_symbol_hint'.tr(), style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface)),
                  Icon(Icons.keyboard_arrow_down, color: theme.colorScheme.onSurfaceVariant, size: 20),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Size Input with Tabs
          Row(
            children: [
              Text('manual.investment_size'.tr(), style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () => setState(() => _isAsset = false),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: !_isAsset ? cyanColor : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text('USDT', style: theme.textTheme.labelSmall?.copyWith(color: !_isAsset ? Colors.white : theme.colorScheme.onSurfaceVariant, fontWeight: FontWeight.bold)),
                ),
              ),
              GestureDetector(
                onTap: () => setState(() => _isAsset = true),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _isAsset ? cyanColor : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text('Asset', style: theme.textTheme.labelSmall?.copyWith(color: _isAsset ? Colors.white : theme.colorScheme.onSurfaceVariant, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: theme.colorScheme.outline.withOpacity(0.2)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('10', style: theme.textTheme.titleMedium),
                Text(_isAsset ? 'QTY' : 'USDT', style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Margin Mode
          Text('manual.margin_mode'.tr(), style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 8),
          PopupMenuButton<String>(
            position: PopupMenuPosition.under,
            color: AppTheme.surfaceContainerHighest,
            offset: const Offset(0, 4),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            onSelected: (val) => setState(() => _marginMode = val),
            itemBuilder: (context) => _marginOptions.map((mode) {
              final isSelected = mode == _marginMode;
              return PopupMenuItem<String>(
                value: mode,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 24,
                        child: isSelected ? Icon(Icons.check, size: 18, color: theme.colorScheme.onSurface) : null,
                      ),
                      Text(
                        mode,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: isSelected ? theme.colorScheme.onSurface : theme.colorScheme.onSurfaceVariant,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: theme.colorScheme.outline.withOpacity(0.2)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_marginMode ?? 'manual.select_mode_hint'.tr(), style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface)),
                  Icon(Icons.keyboard_arrow_down, color: theme.colorScheme.onSurfaceVariant, size: 20),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Leverage Slider
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${'manual.leverage'.tr()}: ${_leverage.toInt()}x', style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              Container(
                width: 60,
                height: 32,
                decoration: BoxDecoration(
                  color: AppTheme.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: theme.colorScheme.outline.withOpacity(0.2)),
                ),
                child: TextField(
                  controller: _leverageController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.only(bottom: 12),
                  ),
                  onChanged: (val) {
                    final newVal = double.tryParse(val);
                    if (newVal != null && newVal >= 1 && newVal <= 125) {
                      setState(() => _leverage = newVal);
                    }
                  },
                ),
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: cyanColor,
              inactiveTrackColor: AppTheme.surfaceContainerHighest,
              thumbColor: cyanColor,
              overlayColor: cyanColor.withOpacity(0.2),
              trackHeight: 4,
            ),
            child: Slider(
              value: _leverage,
              min: 1,
              max: 125,
              onChanged: (val) {
                setState(() {
                  _leverage = val;
                  _leverageController.text = val.toInt().toString();
                });
              },
            ),
          ),
          const SizedBox(height: 24),

          // LONG / SHORT
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00C853),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  alignment: Alignment.center,
                  child: Text('LONG', style: theme.textTheme.titleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF3D00),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  alignment: Alignment.center,
                  child: Text('SHORT', style: theme.textTheme.titleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Close all positions
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFFF3D00).withOpacity(0.5)),
              borderRadius: BorderRadius.circular(6),
              color: const Color(0xFFFF3D00).withOpacity(0.1),
            ),
            alignment: Alignment.center,
            child: Text('manual.close_all_positions'.tr(), style: theme.textTheme.titleSmall?.copyWith(color: const Color(0xFFFF3D00), fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildInteractiveDropdown(ThemeData theme, String hint, String? currentValue, List<String> options, ValueChanged<String?> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2), // DropdownButton has default padding, making it smaller vertically to match design height
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.2)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: currentValue,
          hint: Text(hint, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          icon: Icon(Icons.keyboard_arrow_down, color: theme.colorScheme.onSurfaceVariant, size: 20),
          dropdownColor: AppTheme.surfaceContainerHigh,
          items: options.map((String option) {
            return DropdownMenuItem<String>(
              value: option,
              child: Text(option, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface)),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildDropdown(ThemeData theme, String hint) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(hint, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface)),
          Icon(Icons.keyboard_arrow_down, color: theme.colorScheme.onSurfaceVariant, size: 20),
        ],
      ),
    );
  }
}
