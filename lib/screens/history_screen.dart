import 'package:flutter/material.dart';
import '../widgets/history/history_top_bar.dart';
import '../widgets/history/history_header_section.dart';
import '../widgets/history/filter_action_bar_section.dart';
import '../widgets/history/trade_history_table_section.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // max-w-7xl mx-auto -> constrains width on very large screens
    return Scaffold(
      backgroundColor: const Color(0xFF0e1514),
      appBar: const HistoryTopBar(),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1280), // 7xl approx
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HistoryHeaderSection(),
                  SizedBox(height: 32),
                  FilterActionBarSection(),
                  SizedBox(height: 32),
                  TradeHistoryTableSection(),
                  SizedBox(height: 120), // Padding for persistent BottomNavBar
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
