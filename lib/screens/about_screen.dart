import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../theme/app_theme.dart';
import '../widgets/top_bar.dart';
import '../widgets/bottom_nav_bar.dart';
import 'main_wrapper.dart';
import 'guide_screen.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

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
                  _HeroSection(),
                  SizedBox(height: 80),
                  _FeaturesSection(),
                  SizedBox(height: 80),
                  _GettingStartedSection(),
                  SizedBox(height: 80),
                  _PerformanceSection(),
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
// 1. HERO SECTION
// -----------------------------------------------------
class _HeroSection extends StatelessWidget {
  const _HeroSection();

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
            'about.hero_badge'.tr(),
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
          'about.hero_title'.tr(),
          textAlign: TextAlign.center,
          style: theme.textTheme.displayMedium?.copyWith(
            fontWeight: FontWeight.w900,
            fontSize: isDesktop ? 64 : 42,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'about.hero_subtitle'.tr(),
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 40),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const GuideScreen()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 18),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: Text('about.btn_learn_more'.tr(), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ],
    );
  }
}

// -----------------------------------------------------
// 2. FEATURES SECTION
// -----------------------------------------------------
class _FeaturesSection extends StatelessWidget {
  const _FeaturesSection();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.of(context).size.width >= 768;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('about.feature_title'.tr(), style: theme.textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Text(
          'about.feature_subtitle'.tr(),
          style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 48),
        if (isDesktop)
          Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _FeatureCard(icon: Icons.auto_graph, title: 'about.feature_card1_title'.tr(), desc: 'about.feature_card1_desc'.tr())),
              const SizedBox(width: 24),
              Expanded(child: _FeatureCard(icon: Icons.all_inclusive, title: 'about.feature_card2_title'.tr(), desc: 'about.feature_card2_desc'.tr())),
              const SizedBox(width: 24),
              Expanded(child: _FeatureCard(icon: Icons.security, title: 'about.feature_card3_title'.tr(), desc: 'about.feature_card3_desc'.tr())),
            ],
          )
        else
          Column(
            children: [
              _FeatureCard(icon: Icons.auto_graph, title: 'about.feature_card1_title'.tr(), desc: 'about.feature_card1_desc'.tr()),
              const SizedBox(height: 24),
              _FeatureCard(icon: Icons.all_inclusive, title: 'about.feature_card2_title'.tr(), desc: 'about.feature_card2_desc'.tr()),
              const SizedBox(height: 24),
              _FeatureCard(icon: Icons.security, title: 'about.feature_card3_title'.tr(), desc: 'about.feature_card3_desc'.tr()),
            ],
          ),
      ],
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;

  const _FeatureCard({required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.05)),
      ),
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: theme.colorScheme.primary, size: 32),
          ),
          const SizedBox(height: 24),
          Text(title, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(desc, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant, height: 1.5)),
        ],
      ),
    );
  }
}

// -----------------------------------------------------
// 3. GETTING STARTED SECTION
// -----------------------------------------------------
class _GettingStartedSection extends StatelessWidget {
  const _GettingStartedSection();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.of(context).size.width >= 768;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('about.start_badge'.tr(), style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text('about.start_title'.tr(), style: theme.textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 48),
        if (isDesktop)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _ActionBox(title: 'about.start_card1_title'.tr(), stat: 'about.start_card1_stat'.tr(), desc: 'about.start_card1_desc'.tr(), btn: 'about.start_card1_btn'.tr(), isPrimary: true)),
                const SizedBox(width: 24),
                Expanded(child: _ActionBox(title: 'about.start_card2_title'.tr(), stat: 'about.start_card2_stat'.tr(), desc: 'about.start_card2_desc'.tr(), btn: 'about.start_card2_btn'.tr(), isPrimary: false)),
              ],
            ),
          )
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _ActionBox(title: 'about.start_card1_title'.tr(), stat: 'about.start_card1_stat'.tr(), desc: 'about.start_card1_desc'.tr(), btn: 'about.start_card1_btn'.tr(), isPrimary: true),
              const SizedBox(height: 24),
              _ActionBox(title: 'about.start_card2_title'.tr(), stat: 'about.start_card2_stat'.tr(), desc: 'about.start_card2_desc'.tr(), btn: 'about.start_card2_btn'.tr(), isPrimary: false),
            ],
          )
      ],
    );
  }
}

class _ActionBox extends StatelessWidget {
  final String title;
  final String stat;
  final String desc;
  final String btn;
  final bool isPrimary;

  const _ActionBox({required this.title, required this.stat, required this.desc, required this.btn, required this.isPrimary});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = isPrimary ? theme.colorScheme.primary.withOpacity(0.05) : AppTheme.surfaceContainerLow;
    final borderColor = isPrimary ? theme.colorScheme.primary.withOpacity(0.3) : theme.colorScheme.outline.withOpacity(0.1);

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      padding: const EdgeInsets.all(40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(stat, style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 16),
              Text(title, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Text(desc, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant, height: 1.5)),
            ],
          ),
          const SizedBox(height: 48),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: isPrimary ? theme.colorScheme.primary : AppTheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(
              btn, 
              style: TextStyle(
                color: isPrimary ? Colors.black : theme.colorScheme.onSurface, 
                fontWeight: FontWeight.bold,
                letterSpacing: 1.0,
              )
            ),
          )
        ],
      ),
    );
  }
}

// -----------------------------------------------------
// 4. PERFORMANCE SECTION
// -----------------------------------------------------
class _PerformanceSection extends StatelessWidget {
  const _PerformanceSection();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.of(context).size.width >= 768;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('about.perf_title'.tr(), style: theme.textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 48),
        if (isDesktop)
          Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _ReviewCard(title: 'about.perf_card1_title'.tr(), subtitle: 'about.perf_card1_sub'.tr(), desc: 'about.perf_card1_desc'.tr())),
              const SizedBox(width: 24),
              Expanded(child: _ReviewCard(title: 'about.perf_card2_title'.tr(), subtitle: 'about.perf_card2_sub'.tr(), desc: 'about.perf_card2_desc'.tr())),
            ],
          )
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _ReviewCard(title: 'about.perf_card1_title'.tr(), subtitle: 'about.perf_card1_sub'.tr(), desc: 'about.perf_card1_desc'.tr()),
              const SizedBox(height: 24),
              _ReviewCard(title: 'about.perf_card2_title'.tr(), subtitle: 'about.perf_card2_sub'.tr(), desc: 'about.perf_card2_desc'.tr()),
            ],
          )
      ],
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String desc;

  const _ReviewCard({required this.title, required this.subtitle, required this.desc});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
      ),
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.star, color: Colors.amber, size: 20),
              Icon(Icons.star, color: Colors.amber, size: 20),
              Icon(Icons.star, color: Colors.amber, size: 20),
              Icon(Icons.star, color: Colors.amber, size: 20),
              Icon(Icons.star, color: Colors.amber, size: 20),
            ],
          ),
          const SizedBox(height: 24),
          Text(title, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
          const SizedBox(height: 8),
          Text(subtitle, style: TextStyle(fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface)),
          const SizedBox(height: 16),
          Text(desc, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant, height: 1.5, fontStyle: FontStyle.italic)),
        ],
      ),
    );
  }
}

// -----------------------------------------------------
// 5. FAQ SECTION
// -----------------------------------------------------
class _FAQSection extends StatelessWidget {
  const _FAQSection();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final faqs = [
      {'q': 'about.faq1_q'.tr(), 'a': 'about.faq1_a'.tr()},
      {'q': 'about.faq2_q'.tr(), 'a': 'about.faq2_a'.tr()},
      {'q': 'about.faq3_q'.tr(), 'a': 'about.faq3_a'.tr()},
      {'q': 'about.faq4_q'.tr(), 'a': 'about.faq4_a'.tr()},
      {'q': 'about.faq5_q'.tr(), 'a': 'about.faq5_a'.tr()},
      {'q': 'about.faq6_q'.tr(), 'a': 'about.faq6_a'.tr()},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('about.faq_title'.tr(), style: theme.textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 32),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: theme.colorScheme.outline.withOpacity(0.05)),
          ),
          child: Column(
            children: faqs.map((faq) => _buildFaqItem(theme, faq['q']!, faq['a']!)).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildFaqItem(ThemeData theme, String question, String answer) {
    return Theme(
      data: theme.copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        title: Text(question, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
        collapsedIconColor: theme.colorScheme.primary,
        iconColor: theme.colorScheme.primary,
        childrenPadding: const EdgeInsets.only(left: 16, right: 16, bottom: 24),
        children: [
          Text(
            answer,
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
