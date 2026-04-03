import 'package:flutter/material.dart';
import '../widgets/auto/auto_top_bar.dart';
import '../widgets/auto/trading_bot_settings_section.dart';
import '../widgets/auto/bot_list_section.dart';

class AutoScreen extends StatefulWidget {
  const AutoScreen({super.key});

  @override
  State<AutoScreen> createState() => _AutoScreenState();
}

class _AutoScreenState extends State<AutoScreen> {
  final GlobalKey<BotListSectionState> _botListKey = GlobalKey<BotListSectionState>();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;

    return Scaffold(
      backgroundColor: const Color(0xFF0e1514),
      appBar: const AutoTopBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 32.0 : 12.0,
            vertical: 32.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: TradingBotSettingsSection(
                        onSave: (bot) => _botListKey.currentState?.addBot(bot),
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      flex: 1,
                      child: BotListSection(key: _botListKey),
                    ),
                  ],
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TradingBotSettingsSection(
                      onSave: (bot) => _botListKey.currentState?.addBot(bot),
                    ),
                    const SizedBox(height: 24),
                    BotListSection(key: _botListKey),
                  ],
                ),
              const SizedBox(height: 120), // Padding for persistent BottomNavBar
            ],
          ),
        ),
      ),
    );
  }
}
