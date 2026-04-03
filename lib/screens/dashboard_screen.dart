import 'package:flutter/material.dart';

// Top level placeholders since the widgets are not yet created.
import '../widgets/top_bar.dart';
import '../theme/app_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import '../widgets/api_setup_card.dart';
import '../widgets/api_history_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<Map<String, dynamic>> _savedApis = [
    {
      'date': '2026. 3. 24. 오후 3:17:09',
      'exchange': 'Realbit',
      'exchangeBadge': 'REALBIT',
      'uid': '10000074',
      'createdDate': '2026. 3. 24.',
    },
    {
      'date': '2026. 3. 18. 오후 10:51:23',
      'exchange': 'WebSea',
      'exchangeBadge': 'WEBSEA',
      'uid': '1234',
      'createdDate': '2026. 3. 18.',
    }
  ];

  void _handleSave(Map<String, dynamic> data) {
    setState(() {
      _savedApis.insert(0, data);
    });
  }

  void _handleDelete(Set<int> indices) {
    setState(() {
      final sortedIndices = indices.toList()..sort((a, b) => b.compareTo(a));
      for (int i in sortedIndices) {
        if (i >= 0 && i < _savedApis.length) {
          _savedApis.removeAt(i);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Check screen width for responsive layout
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;
    final theme = Theme.of(context);
    
    return Scaffold(
      extendBody: true, // Important for bottom navbar glass blur effect to overflow body
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(80),
        child: TopBar(),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 32.0 : 16.0, 
            vertical: 48.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.person_outline, color: theme.colorScheme.primary, size: 32),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('api.personal_settings'.tr(), style: theme.textTheme.displaySmall?.copyWith(fontSize: 28, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('api.personal_settings_desc'.tr(), style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 48),

              // Main Layout
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 4,
                      child: ApiSetupCard(onSave: _handleSave),
                    ),
                    const SizedBox(width: 32),
                    Expanded(
                      flex: 8,
                      child: ApiHistoryCard(apis: _savedApis, onDelete: _handleDelete),
                    ),
                  ],
                )
              else
                Column(
                  children: [
                    ApiSetupCard(onSave: _handleSave),
                    const SizedBox(height: 32),
                    ApiHistoryCard(apis: _savedApis, onDelete: _handleDelete),
                  ],
                ),
              const SizedBox(height: 100), // padding for bottom nav
            ],
          ),
        ),
      ),
    );
  }
}
