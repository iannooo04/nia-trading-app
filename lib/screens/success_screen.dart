import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../theme/app_theme.dart';
import '../widgets/top_bar.dart';
import '../widgets/bottom_nav_bar.dart';
import 'main_wrapper.dart';

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  int _selectedCategoryIndex = 0;
  late List<String> _categories;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _categories = [
      'success.cat_all'.tr(),
      'success.cat_trend'.tr(),
      'success.cat_sentiment'.tr(),
      'success.cat_macro'.tr(),
    ];
    // The selected category is managed by _selectedCategoryIndex
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(80),
        child: TopBar(),
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: -1,
        onItemSelected: (index) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => MainWrapper(initialIndex: index)),
            (route) => false,
          );
        },
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1024),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _HeaderSection(),
                  const SizedBox(height: 48),
                  _buildCategories(context),
                  const SizedBox(height: 48),
                  _buildCardsList(),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategories(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _categories.asMap().entries.map((entry) {
          final isSelected = _selectedCategoryIndex == entry.key;
          return Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: InkWell(
              onTap: () {
                setState(() {
                  _selectedCategoryIndex = entry.key;
                });
              },
              borderRadius: BorderRadius.circular(24),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? theme.colorScheme.primary : AppTheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isSelected ? Colors.transparent : theme.colorScheme.outline.withOpacity(0.2),
                  ),
                ),
                child: Text(
                  entry.value,
                  style: TextStyle(
                    color: isSelected ? Colors.black : theme.colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCardsList() {
    // Determine which cards to show based on selected filter
    final cat = _categories[_selectedCategoryIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (cat == 'success.cat_all'.tr() || cat == 'success.cat_trend'.tr()) ...[
          _ReportCard(
            category: 'success.cat_trend'.tr(),
            title: 'success.title_trend'.tr(),
            desc: 'success.desc_trend'.tr(),
            metricTitle: 'success.metric_annual'.tr(),
            metricValue: '+145%',
            metricColor: Colors.greenAccent,
            badgeIcon: Icons.trending_up,
          ),
          const SizedBox(height: 32),
        ],
        if (cat == 'success.cat_all'.tr() || cat == 'success.cat_sentiment'.tr()) ...[
          _ReportCard(
            category: 'success.cat_sentiment'.tr(),
            title: 'success.title_sentiment'.tr(),
            desc: 'success.desc_sentiment'.tr(),
            metricTitle: 'success.metric_mdd'.tr(),
            metricValue: '-5%',
            metricColor: Colors.redAccent,
            badgeIcon: Icons.psychology,
          ),
          const SizedBox(height: 32),
        ],
        if (cat == 'success.cat_all'.tr() || cat == 'success.cat_macro'.tr()) ...[
          _ReportCard(
            category: 'success.cat_macro'.tr(),
            title: 'success.title_macro'.tr(),
            desc: 'success.desc_macro'.tr(),
            metricTitle: 'success.metric_risk'.tr(),
            metricValue: '60%',
            metricColor: Colors.blueAccent,
            badgeIcon: Icons.public,
          ),
        ],
      ],
    );
  }
}

// -----------------------------------------------------
// 1. Header Section
// -----------------------------------------------------
class _HeaderSection extends StatelessWidget {
  const _HeaderSection();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.of(context).size.width >= 768;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: theme.colorScheme.primary.withOpacity(0.3)),
          ),
          child: Text(
            'Quanty Case Study',
            style: TextStyle(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
              fontSize: 12,
              letterSpacing: 1.0,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'success.header_title'.tr(),
          style: theme.textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.w900,
            fontSize: isDesktop ? 56 : 38,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'success.header_desc'.tr(),
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}

// -----------------------------------------------------
// 2. Report Card Section
// -----------------------------------------------------
class _ReportCard extends StatelessWidget {
  final String category;
  final String title;
  final String desc;
  final String metricTitle;
  final String metricValue;
  final Color metricColor;
  final IconData badgeIcon;

  const _ReportCard({
    required this.category,
    required this.title,
    required this.desc,
    required this.metricTitle,
    required this.metricValue,
    required this.metricColor,
    required this.badgeIcon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.of(context).size.width >= 768;

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Card Body
          Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Tags
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(badgeIcon, color: theme.colorScheme.onSurfaceVariant, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          category,
                          style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.verified, color: theme.colorScheme.primary, size: 14),
                          const SizedBox(width: 6),
                          Text('success.verified'.tr(), style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold, fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                
                if (isDesktop)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 3, child: _buildTextContent(theme)),
                      const SizedBox(width: 48),
                      Expanded(flex: 2, child: _buildMetricBox(theme)),
                    ],
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTextContent(theme),
                      const SizedBox(height: 32),
                      _buildMetricBox(theme),
                    ],
                  ),
              ],
            ),
          ),
          
          // Action Bottom Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
            decoration: BoxDecoration(
              color: AppTheme.surfaceContainerLowest,
              border: Border(top: BorderSide(color: theme.colorScheme.outline.withOpacity(0.1))),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'success.core_report'.tr(), 
                    style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                  ),
                ),
                const SizedBox(width: 16),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'success.view_details'.tr(), 
                      style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.arrow_forward, color: theme.colorScheme.primary, size: 20),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextContent(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 16),
        Text(
          desc,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildMetricBox(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerHighest.withOpacity(0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: metricColor.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: metricColor.withOpacity(0.05),
            blurRadius: 40,
            spreadRadius: 10,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(metricTitle, style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 8),
          Text(
            metricValue,
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.w900,
              color: metricColor,
              shadows: [
                Shadow(color: metricColor.withOpacity(0.4), blurRadius: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
