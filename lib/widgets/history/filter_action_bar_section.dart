import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../theme/app_theme.dart';

class FilterActionBarSection extends StatefulWidget {
  const FilterActionBarSection({super.key});

  @override
  State<FilterActionBarSection> createState() => _FilterActionBarSectionState();
}

class _FilterActionBarSectionState extends State<FilterActionBarSection> {
  String? _exchange;
  String? _market;
  String? _symbol;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _exchange ??= 'history.all_exchanges'.tr();
    _market ??= 'history.all_markets'.tr();
    _symbol ??= 'history.all_symbols'.tr();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.of(context).size.width >= 1024;
    const cyanColor = Color(0xFF00E5FF);

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: isDesktop 
          ? _buildDesktopLayout(theme, cyanColor)
          : _buildMobileLayout(theme, cyanColor),
    );
  }

  Widget _buildDesktopLayout(ThemeData theme, Color cyanColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: _buildFilterColumn(theme, 'history.exchange'.tr(), _exchange!, ['history.all_exchanges'.tr(), 'Realbit', 'WebSea'], (v) => setState(() => _exchange = v)),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildFilterColumn(theme, 'history.market'.tr(), _market!, ['history.all_markets'.tr(), 'SPOT', 'FUTURES'], (v) => setState(() => _market = v)),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildFilterColumn(theme, 'history.symbol'.tr(), _symbol!, ['history.all_symbols'.tr(), 'BTC_USDT', 'ETH_USDT', 'XRP_USDT'], (v) => setState(() => _symbol = v)),
        ),
        const SizedBox(width: 24),
        _buildActionButtons(cyanColor, theme),
      ],
    );
  }

  Widget _buildMobileLayout(ThemeData theme, Color cyanColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildFilterColumn(theme, 'history.exchange'.tr(), _exchange!, ['history.all_exchanges'.tr(), 'Realbit', 'WebSea'], (v) => setState(() => _exchange = v)),
        const SizedBox(height: 16),
        _buildFilterColumn(theme, 'history.market'.tr(), _market!, ['history.all_markets'.tr(), 'SPOT', 'FUTURES'], (v) => setState(() => _market = v)),
        const SizedBox(height: 16),
        _buildFilterColumn(theme, 'history.symbol'.tr(), _symbol!, ['history.all_symbols'.tr(), 'BTC_USDT', 'ETH_USDT', 'XRP_USDT'], (v) => setState(() => _symbol = v)),
        const SizedBox(height: 24),
        _buildActionButtons(cyanColor, theme),
      ],
    );
  }

  Widget _buildFilterColumn(ThemeData theme, String label, String value, List<String> options, Function(String) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        const SizedBox(height: 8),
        Container(
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFF1b2120),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              dropdownColor: const Color(0xFF1b2120),
              icon: Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Icon(Icons.arrow_drop_down, color: theme.colorScheme.onSurfaceVariant),
              ),
              items: options.map((opt) => DropdownMenuItem(
                value: opt,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(opt, style: theme.textTheme.bodyMedium),
                ),
              )).toList(),
              onChanged: (val) {
                if (val != null) onChanged(val);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(Color cyanColor, ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.filter_alt_outlined, color: Colors.black, size: 18),
          label: Text('history.search'.tr(), style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          style: ElevatedButton.styleFrom(
            backgroundColor: cyanColor,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),
            minimumSize: const Size(0, 48),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFF1b2120),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
          ),
          child: IconButton(
            onPressed: () {},
            icon: Icon(Icons.refresh, color: theme.colorScheme.onSurfaceVariant, size: 20),
          ),
        ),
      ],
    );
  }
}
