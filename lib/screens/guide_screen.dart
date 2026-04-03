import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../theme/app_theme.dart';
import '../widgets/top_bar.dart';
import '../widgets/bottom_nav_bar.dart';
import 'main_wrapper.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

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
                children: const [
                  _HeaderSection(),
                  SizedBox(height: 56),
                  _StepOverviewSection(),
                  SizedBox(height: 80),
                  _DetailCardsSection(),
                  SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ),
      ),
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
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: theme.colorScheme.primary.withOpacity(0.3)),
          ),
          child: Text(
            'guide_screen.badge'.tr(),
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
          'guide_screen.title'.tr(),
          textAlign: TextAlign.center,
          style: theme.textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.w900,
            fontSize: isDesktop ? 64 : 42,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'guide_screen.subtitle'.tr(),
          textAlign: TextAlign.center,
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
// 2. 4-Step Overview
// -----------------------------------------------------
class _StepOverviewSection extends StatelessWidget {
  const _StepOverviewSection();

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 768;

    final steps = [
      {'step': 'guide_screen.step1'.tr(), 'title': 'guide_screen.step1_title'.tr(), 'desc': 'guide_screen.step1_desc'.tr(), 'icon': Icons.api},
      {'step': 'guide_screen.step2'.tr(), 'title': 'guide_screen.step2_title'.tr(), 'desc': 'guide_screen.step2_desc'.tr(), 'icon': Icons.tune},
      {'step': 'guide_screen.step3'.tr(), 'title': 'guide_screen.step3_title'.tr(), 'desc': 'guide_screen.step3_desc'.tr(), 'icon': Icons.smart_toy},
      {'step': 'guide_screen.step4'.tr(), 'title': 'guide_screen.step4_title'.tr(), 'desc': 'guide_screen.step4_desc'.tr(), 'icon': Icons.query_stats},
    ];

    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: steps.map((s) => Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: _DetailedStepCard(step: s),
          ),
        )).toList(),
      );
    } else {
      return Column(
        children: steps.map((s) => Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: _DetailedStepCard(step: s),
        )).toList(),
      );
    }
  }
}

class _DetailedStepCard extends StatelessWidget {
  final Map<String, dynamic> step;

  const _DetailedStepCard({required this.step});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.05)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(step['icon'] as IconData, color: theme.colorScheme.primary, size: 24),
              ),
              const SizedBox(width: 16),
              Text(
                step['step'] as String,
                style: TextStyle(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            step['title'] as String,
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            step['desc'] as String,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------
// 3. Detail Cards Section
// -----------------------------------------------------
class _DetailCardsSection extends StatelessWidget {
  const _DetailCardsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: const [
        _WarningCard(),
        SizedBox(height: 32),
        _TipCard(),
        SizedBox(height: 32),
        _NoticeCard(),
        SizedBox(height: 32),
        _ExecutionCard(),
      ],
    );
  }
}

// -- Shared Card Widget Builder --
class _GuidanceCard extends StatelessWidget {
  final String label;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final List<String> listItems;

  const _GuidanceCard({
    required this.label,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.listItems,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.of(context).size.width >= 768;

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ],
      ),
      padding: EdgeInsets.all(isDesktop ? 40 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: color, size: 16),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(title, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(subtitle, style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 32),
          Column(
            children: listItems.asMap().entries.map((entry) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${entry.key + 1}',
                      style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      entry.value,
                      style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                    ),
                  )
                ],
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }
}

class _WarningCard extends StatelessWidget {
  const _WarningCard();

  @override
  Widget build(BuildContext context) {
    return _GuidanceCard(
      label: 'guide_screen.warn_badge'.tr(),
      title: 'guide_screen.warn_title'.tr(),
      subtitle: 'guide_screen.warn_sub'.tr(),
      icon: Icons.warning_amber_rounded,
      color: Colors.redAccent,
      listItems: [
        'guide_screen.warn_list1'.tr(),
        'guide_screen.warn_list2'.tr(),
        'guide_screen.warn_list3'.tr(),
      ],
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard();

  @override
  Widget build(BuildContext context) {
    return _GuidanceCard(
      label: 'guide_screen.tip_badge'.tr(),
      title: 'guide_screen.tip_title'.tr(),
      subtitle: 'guide_screen.tip_sub'.tr(),
      icon: Icons.lightbulb,
      color: Colors.greenAccent,
      listItems: [
        'guide_screen.tip_list1'.tr(),
        'guide_screen.tip_list2'.tr(),
      ],
    );
  }
}

class _NoticeCard extends StatelessWidget {
  const _NoticeCard();

  @override
  Widget build(BuildContext context) {
    return _GuidanceCard(
      label: 'guide_screen.notice_badge'.tr(),
      title: 'guide_screen.notice_title'.tr(),
      subtitle: 'guide_screen.notice_sub'.tr(),
      icon: Icons.menu_book,
      color: Colors.blueAccent,
      listItems: [
        'guide_screen.notice_list1'.tr(),
        'guide_screen.notice_list2'.tr(),
        'guide_screen.notice_list3'.tr(),
      ],
    );
  }
}

class _ExecutionCard extends StatelessWidget {
  const _ExecutionCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return _GuidanceCard(
      label: 'guide_screen.exec_badge'.tr(),
      title: 'guide_screen.exec_title'.tr(),
      subtitle: 'guide_screen.exec_sub'.tr(),
      icon: Icons.rocket_launch,
      color: theme.colorScheme.primary,
      listItems: [
        'guide_screen.exec_list1'.tr(),
        'guide_screen.exec_list2'.tr(),
        'guide_screen.exec_list3'.tr(),
      ],
    );
  }
}
