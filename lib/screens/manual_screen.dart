import 'package:flutter/material.dart';
import '../widgets/manual/manual_top_bar.dart';
import '../widgets/manual/asset_header_section.dart';
import '../widgets/manual/candle_chart_section.dart';
import '../widgets/manual/order_book_section.dart';
import '../widgets/manual/direct_order_panel.dart';
import '../widgets/manual/active_positions_panel.dart';
import '../widgets/manual/execution_logs_panel.dart';

class ManualScreen extends StatelessWidget {
  const ManualScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;

    return Scaffold(
      backgroundColor: const Color(0xFF0e1514),
      appBar: const ManualTopBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 32.0 : 16.0,
            vertical: 24.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isDesktop) ...[
                // Top Row: Chart (Flex 8) + Order Book (Flex 4)
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 8,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AssetHeaderSection(),
                          SizedBox(height: 24),
                          CandleChartSection(),
                        ],
                      ),
                    ),
                    SizedBox(width: 24),
                    Expanded(
                      flex: 4,
                      child: OrderBookSection(),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                // Bottom Row: Direct Order (Flex 3 or 4) + Positions/Logs (Flex 9 or 8)
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: DirectOrderPanel(),
                    ),
                    SizedBox(width: 24),
                    Expanded(
                      flex: 9,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ActivePositionsPanel(),
                          SizedBox(height: 24),
                          ExecutionLogsPanel(),
                        ],
                      ),
                    ),
                  ],
                ),
              ] else ...[
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AssetHeaderSection(),
                    SizedBox(height: 24),
                    CandleChartSection(),
                    SizedBox(height: 24),
                    OrderBookSection(),
                    SizedBox(height: 24),
                    DirectOrderPanel(),
                    SizedBox(height: 24),
                    ActivePositionsPanel(),
                    SizedBox(height: 24),
                    ExecutionLogsPanel(),
                  ],
                ),
              ],
              const SizedBox(height: 120), // Padding for persistent BottomNavBar
            ],
          ),
        ),
      ),
    );
  }
}
