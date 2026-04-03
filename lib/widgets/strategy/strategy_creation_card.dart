import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../theme/app_theme.dart';

class StrategyCreationCard extends StatefulWidget {
  final Map<String, dynamic>? editData;
  final VoidCallback? onCancel;
  final Function(Map<String, dynamic>)? onSubmit;

  const StrategyCreationCard({super.key, this.editData, this.onCancel, this.onSubmit});

  @override
  State<StrategyCreationCard> createState() => _StrategyCreationCardState();
}

class _StrategyCreationCardState extends State<StrategyCreationCard> {
  int _selectedType = 0; // 0: Aggressive, 1: Neutral, 2: Defensive
  bool _allowReverse = false;
  bool _useMartingale = true;

  late TextEditingController _nameController;
  late TextEditingController _baseEntryController;
  late TextEditingController _maxEntryController;
  late TextEditingController _leverageController;
  late TextEditingController _martingaleController;

  @override
  void initState() {
    super.initState();
    _initControllers();
  }

  @override
  void didUpdateWidget(covariant StrategyCreationCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.editData != oldWidget.editData) {
      _initControllers();
    }
  }

  void _initControllers() {
    final data = widget.editData;
    _nameController = TextEditingController(text: data?['name'] as String? ?? '');
    _selectedType = data?['type'] as int? ?? 0;
    _baseEntryController = TextEditingController(text: data?['baseEntry'] as String? ?? '10');
    _maxEntryController = TextEditingController(text: data?['maxEntry'] as String? ?? '100');
    _leverageController = TextEditingController(text: data?['leverage'] as String? ?? '20');
    _allowReverse = data?['allowReverse'] as bool? ?? false;
    _useMartingale = data?['useMartingale'] as bool? ?? true;
    _martingaleController = TextEditingController(text: data?['martingaleMult'] as String? ?? '2.0');
    setState(() {});
  }

  @override
  void dispose() {
    _nameController.dispose();
    _baseEntryController.dispose();
    _maxEntryController.dispose();
    _leverageController.dispose();
    _martingaleController.dispose();
    super.dispose();
  }

  String _getTypeString() {
    switch (_selectedType) {
      case 0: return 'strategy_v2.type_aggressive'.tr();
      case 1: return 'strategy_v2.type_neutral'.tr();
      case 2: return 'strategy_v2.type_defensive'.tr();
      default: return 'strategy_v2.type_aggressive'.tr();
    }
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
                Text(
                  widget.editData != null ? 'strategy_v2.edit_strategy'.tr() : 'strategy_v2.create_new'.tr(),
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                Icon(Icons.keyboard_arrow_up, color: theme.colorScheme.onSurfaceVariant),
              ],
            ),
          ),
          Divider(height: 1, color: theme.colorScheme.outline.withOpacity(0.1)),
          
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Strategy Name
                Text('strategy_v2.strategy_name'.tr(), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                const SizedBox(height: 8),
                _buildInputField(theme, 'strategy_v2.strategy_name_hint'.tr(), controller: _nameController),
                const SizedBox(height: 8),
                Text('strategy_v2.strategy_name_tip'.tr(namedArgs: {'type': _getTypeString()}), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                const SizedBox(height: 32),

                // Strategy Type Selection
                Text('strategy_v2.select_type'.tr(), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                const SizedBox(height: 8),
                if (isDesktop)
                  Row(
                    children: [
                      Expanded(child: _buildTypeCard(theme, 0, 'strategy_v2.ai_aggressive'.tr(), 'strategy_v2.ai_aggressive_desc'.tr(), Icons.memory)),
                      const SizedBox(width: 16),
                      Expanded(child: _buildTypeCard(theme, 1, 'strategy_v2.ai_neutral'.tr(), 'strategy_v2.ai_neutral_desc'.tr(), Icons.memory)),
                      const SizedBox(width: 16),
                      Expanded(child: _buildTypeCard(theme, 2, 'strategy_v2.ai_defensive'.tr(), 'strategy_v2.ai_defensive_desc'.tr(), Icons.memory)),
                    ],
                  )
                else
                  Column(
                    children: [
                      _buildTypeCard(theme, 0, 'strategy_v2.ai_aggressive'.tr(), 'strategy_v2.ai_aggressive_desc'.tr(), Icons.memory),
                      const SizedBox(height: 16),
                      _buildTypeCard(theme, 1, 'strategy_v2.ai_neutral'.tr(), 'strategy_v2.ai_neutral_desc'.tr(), Icons.memory),
                      const SizedBox(height: 16),
                      _buildTypeCard(theme, 2, 'strategy_v2.ai_defensive'.tr(), 'strategy_v2.ai_defensive_desc'.tr(), Icons.memory),
                    ],
                  ),
                const SizedBox(height: 48),

                // Entry Settings Header
                _buildSectionHeader(theme, 'strategy_v2.entry_settings'.tr()),
                const SizedBox(height: 24),
                
                if (isDesktop)
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('strategy_v2.base_entry'.tr(), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                            const SizedBox(height: 8),
                            _buildInputField(theme, '', controller: _baseEntryController, suffixText: 'USDT'),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('strategy_v2.max_entry'.tr(), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                            const SizedBox(height: 8),
                            _buildInputField(theme, '', controller: _maxEntryController, suffixText: 'USDT'),
                          ],
                        ),
                      ),
                    ],
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('strategy_v2.base_entry'.tr(), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                      const SizedBox(height: 8),
                      _buildInputField(theme, '', controller: _baseEntryController, suffixText: 'USDT'),
                      const SizedBox(height: 16),
                      Text('strategy_v2.max_entry'.tr(), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                      const SizedBox(height: 8),
                      _buildInputField(theme, '', controller: _maxEntryController, suffixText: 'USDT'),
                    ],
                  ),
                const SizedBox(height: 24),
                
                Text('strategy_v2.leverage'.tr(), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                const SizedBox(height: 8),
                SizedBox(
                  width: isDesktop ? (MediaQuery.of(context).size.width - (isDesktop ? 64 : 32) - 48 - 16) / 2 : double.infinity,
                  child: _buildInputField(theme, '', controller: _leverageController, suffixText: 'x'),
                ),
                const SizedBox(height: 24),

                // Reverse Entry Checkbox
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: theme.colorScheme.outline.withOpacity(0.2)),
                  ),
                  child: Row(
                    children: [
                      Checkbox(
                        value: _allowReverse,
                        onChanged: (val) => setState(() => _allowReverse = val ?? false),
                        activeColor: theme.colorScheme.primary,
                        side: BorderSide(color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5)),
                      ),
                      Text('strategy_v2.allow_reverse'.tr(), style: const TextStyle(fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
                const SizedBox(height: 48),

                // Martingale Settings Header
                _buildSectionHeader(theme, 'strategy_v2.martingale_settings'.tr()),
                const SizedBox(height: 24),

                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: theme.colorScheme.outline.withOpacity(0.2)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('strategy_v2.use_martingale'.tr(), style: const TextStyle(fontWeight: FontWeight.w600)),
                          Switch(
                            value: _useMartingale,
                            onChanged: (val) => setState(() => _useMartingale = val),
                            activeColor: theme.colorScheme.primary,
                            activeTrackColor: theme.colorScheme.primary.withOpacity(0.2),
                          ),
                        ],
                      ),
                      if (_useMartingale) ...[
                        const SizedBox(height: 24),
                        Text('strategy_v2.martingale_multiplier'.tr(), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                        const SizedBox(height: 8),
                        _buildInputField(theme, '', controller: _martingaleController, suffixText: 'x'),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Submit Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (widget.editData != null) ...[
                      TextButton(
                        onPressed: widget.onCancel,
                        style: TextButton.styleFrom(
                          foregroundColor: theme.colorScheme.onSurfaceVariant,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                        ),
                        child: Text('strategy_v2.cancel'.tr(), style: const TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 16),
                    ],
                    ElevatedButton(
                      onPressed: () {
                        final typeStr = _selectedType == 0 ? 'AI_ATTACK' : (_selectedType == 1 ? 'AI_NEUTRAL' : 'AI_DEFENSE');
                        final String nowStr = DateFormat('yyyy. M. d. a h:mm:ss', 'ko').format(DateTime.now());
                        
                        final data = {
                          'id': widget.editData?['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
                          'date': widget.editData?['date'] ?? nowStr,
                          'name': _nameController.text.isEmpty ? '새 전략' : _nameController.text,
                          'typeBadge': typeStr,
                          'desc': 'BOX: ~~-, touch:- | TREND: U:-/L:- | len:14, ADX>=35...',
                          'type': _selectedType,
                          'baseEntry': _baseEntryController.text,
                          'maxEntry': _maxEntryController.text,
                          'leverage': _leverageController.text,
                          'allowReverse': _allowReverse,
                          'useMartingale': _useMartingale,
                          'martingaleMult': _martingaleController.text,
                        };
                        widget.onSubmit?.call(data);

                        if (widget.editData == null) {
                          _nameController.clear();
                          // Keep other defaults intentionally.
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text(
                        widget.editData != null ? 'strategy_v2.apply_edit'.tr() : 'strategy_v2.create_button'.tr(),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(ThemeData theme, String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 16,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildTypeCard(ThemeData theme, int index, String title, String subtitle, IconData icon) {
    final isSelected = _selectedType == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedType = index),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppTheme.surfaceContainer,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? theme.colorScheme.primary : theme.colorScheme.outline.withOpacity(0.2),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [BoxShadow(color: theme.colorScheme.primary.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4))]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant),
                const SizedBox(width: 12),
                Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurface)),
              ],
            ),
            const SizedBox(height: 16),
            Text(subtitle, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(ThemeData theme, String hint, {TextEditingController? controller, String? suffixText}) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.2)),
      ),
      child: TextFormField(
        controller: controller,
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5)),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          suffixText: suffixText,
          suffixStyle: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: 14),
        ),
      ),
    );
  }
}
