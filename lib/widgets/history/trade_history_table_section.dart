import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../theme/app_theme.dart';

class TradeHistoryTableSection extends StatelessWidget {
  const TradeHistoryTableSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Dummy data matching the screenshot
    final List<Map<String, dynamic>> dummyData = [
      {'status': 'history.closed'.tr(), 'exchange': 'realbit', 'symbol': 'ETH/USDT', 'direction': 'LONG', 'leverage': 'x20', 'entryPrice': '2,065.47', 'entryAmount': '5.00', 'pnl': '0.00', 'roi': '-', 'entryTime': '2026-03-31 05:53', 'closeTime': '-'},
      {'status': 'history.closed'.tr(), 'exchange': 'realbit', 'symbol': 'ETH/USDT', 'direction': 'LONG', 'leverage': 'x20', 'entryPrice': '2,065.48', 'entryAmount': '5.00', 'pnl': '0.00', 'roi': '-', 'entryTime': '2026-03-31 05:53', 'closeTime': '-'},
      {'status': 'history.closed'.tr(), 'exchange': 'realbit', 'symbol': 'ETH/USDT', 'direction': 'LONG', 'leverage': 'x20', 'entryPrice': '2,065.40', 'entryAmount': '1.14', 'pnl': '0.00', 'roi': '-', 'entryTime': '2026-03-31 05:50', 'closeTime': '-'},
      {'status': 'history.closed'.tr(), 'exchange': 'realbit', 'symbol': 'ETH/USDT', 'direction': 'LONG', 'leverage': 'x20', 'entryPrice': '2,065.56', 'entryAmount': '5.00', 'pnl': '0.00', 'roi': '-', 'entryTime': '2026-03-31 05:50', 'closeTime': '-'},
      {'status': 'history.closed'.tr(), 'exchange': 'realbit', 'symbol': 'ETH/USDT', 'direction': 'LONG', 'leverage': 'x20', 'entryPrice': '2,067.08', 'entryAmount': '5.00', 'pnl': '0.00', 'roi': '-', 'entryTime': '2026-03-31 05:50', 'closeTime': '-'},
      {'status': 'history.closed'.tr(), 'exchange': 'realbit', 'symbol': 'ETH/USDT', 'direction': 'LONG', 'leverage': 'x20', 'entryPrice': '2,037.54', 'entryAmount': '10.02', 'pnl': '0.00', 'roi': '-', 'entryTime': '2026-03-30 17:29', 'closeTime': '-'},
      {'status': 'history.closed'.tr(), 'exchange': 'realbit', 'symbol': 'ETH/USDT', 'direction': 'LONG', 'leverage': 'x20', 'entryPrice': '2,032.64', 'entryAmount': '9.81', 'pnl': '0.00', 'roi': '-', 'entryTime': '2026-03-30 17:27', 'closeTime': '-'},
      {'status': 'history.closed'.tr(), 'exchange': 'realbit', 'symbol': 'XRP/USDT', 'direction': 'LONG', 'leverage': 'x20', 'entryPrice': '1.34', 'entryAmount': '10.00', 'pnl': '0.00', 'roi': '-', 'entryTime': '2026-03-30 14:20', 'closeTime': '-'},
      {'status': 'history.closed'.tr(), 'exchange': 'realbit', 'symbol': 'ETH/USDT', 'direction': 'LONG', 'leverage': 'x20', 'entryPrice': '2,051.25', 'entryAmount': '9.99', 'pnl': '0.00', 'roi': '-', 'entryTime': '2026-03-30 12:36', 'closeTime': '-'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Table Header info
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'history.total_records'.tr(namedArgs: {'count': dummyData.length.toString()}),
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.chevron_left, color: theme.colorScheme.onSurfaceVariant, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      '1 / 139',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.chevron_right, color: theme.colorScheme.onSurfaceVariant, size: 20),
                  ],
                ),
              ],
            ),
          ),
          Divider(color: theme.colorScheme.outline.withOpacity(0.1), height: 1),
          
          // Responsive Table Wrapper
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 1000), // Ensure column width isn't squashed
              child: Column(
                children: [
                  // Table Header
                  Container(
                    color: const Color(0xFF1b2120).withOpacity(0.5),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    child: Row(
                      children: [
                        _buildColHeader(theme, 'history.status'.tr(), 100),
                        _buildColHeader(theme, 'history.exchange_symbol'.tr(), 160),
                        _buildColHeader(theme, 'history.direction'.tr(), 80),
                        _buildColHeader(theme, 'history.leverage'.tr(), 80),
                        _buildColHeader(theme, 'history.entry_price'.tr(), 100),
                        _buildColHeader(theme, 'history.entry_amount'.tr(), 100),
                        _buildColHeader(theme, 'history.pnl'.tr(), 120),
                        _buildColHeader(theme, 'history.roi'.tr(), 100),
                        _buildColHeader(theme, 'history.entry_time'.tr(), 140),
                        _buildColHeader(theme, 'history.close_time'.tr(), 140),
                      ],
                    ),
                  ),
                  Divider(color: theme.colorScheme.outline.withOpacity(0.1), height: 1),
                  
                  // Table Rows
                  ...dummyData.map((data) => _buildTableRow(theme, data)).toList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColHeader(ThemeData theme, String title, double width) {
    return SizedBox(
      width: width,
      child: Text(
        title,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildTableRow(ThemeData theme, Map<String, dynamic> data) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: theme.colorScheme.outline.withOpacity(0.05))),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          // Status Badge
          SizedBox(
            width: 100,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF2a3231),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  data['status'],
                  style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant, fontSize: 10),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          
          // Exchange / Symbol
          SizedBox(
            width: 160,
            child: RichText(
              text: TextSpan(
                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                children: [
                  TextSpan(text: '${data['exchange']} / ', style: TextStyle(color: theme.colorScheme.onSurfaceVariant)),
                  TextSpan(text: data['symbol'], style: const TextStyle(fontWeight: FontWeight.bold)),
                ]
              ),
            ),
          ),
          
          // Direction
          SizedBox(
            width: 80,
            child: Text(
              data['direction'],
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.greenAccent,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          
          // Leverage
          SizedBox(
            width: 80,
            child: Text(data['leverage'], style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13)),
          ),
          
          // Entry Price
          SizedBox(
            width: 100,
            child: Text(data['entryPrice'], style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13)),
          ),
          
          // Entry Amount
          SizedBox(
            width: 100,
            child: Text(data['entryAmount'], style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13)),
          ),
          
          // Realized PnL
          SizedBox(
            width: 120,
            child: Text(
              data['pnl'], 
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          
          // ROI
          SizedBox(
            width: 100,
            child: Text(data['roi'], style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant, fontSize: 13)),
          ),
          
          // Entry Time
          SizedBox(
            width: 140,
            child: Text(data['entryTime'], style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ),
          
          // Close Time
          SizedBox(
            width: 140,
            child: Text(data['closeTime'], style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ),
        ],
      ),
    );
  }
}
