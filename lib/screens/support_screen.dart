import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../theme/app_theme.dart';
import '../widgets/top_bar.dart';
import '../widgets/bottom_nav_bar.dart';
import 'main_wrapper.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  late List<String> _categories;
  late Map<String, List<Map<String, String>>> _faqData;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _categories = [
      'support.cat_install_error'.tr(),
      'support.cat_account_login'.tr(),
      'support.cat_trade_strategy'.tr(),
      'support.cat_asset_finance'.tr(),
      'support.cat_data_security'.tr(),
    ];

    _faqData = {
      'support.cat_install_error'.tr(): [
        {
          'q': 'support.q_apply_model'.tr(),
          'a': 'support.a_apply_model'.tr()
        },
        {
          'q': 'support.q_data_loading'.tr(),
          'a': 'support.a_data_loading'.tr()
        },
        {
          'q': 'support.q_mobile_app'.tr(),
          'a': 'support.a_mobile_app'.tr()
        },
        {
          'q': 'support.q_notification'.tr(),
          'a': 'support.a_notification'.tr()
        },
      ],
      'support.cat_account_login'.tr(): [
        {
          'q': 'support.q_unlock_account'.tr(),
          'a': 'support.a_unlock_account'.tr()
        },
        {
          'q': 'support.q_2fa'.tr(),
          'a': 'support.a_2fa'.tr()
        },
      ],
      'support.cat_trade_strategy'.tr(): [
        {
          'q': 'support.q_no_trade'.tr(),
          'a': 'support.a_no_trade'.tr()
        },
        {
          'q': 'support.q_backtest_trust'.tr(),
          'a': 'support.a_backtest_trust'.tr()
        },
        {
          'q': 'support.q_leverage'.tr(),
          'a': 'support.a_leverage'.tr()
        },
        {
          'q': 'support.q_stop_loss'.tr(),
          'a': 'support.a_stop_loss'.tr()
        },
      ],
      'support.cat_asset_finance'.tr(): [
        {
          'q': 'support.q_increase_fund'.tr(),
          'a': 'support.a_increase_fund'.tr()
        },
        {
          'q': 'support.q_withdraw'.tr(),
          'a': 'support.a_withdraw'.tr()
        },
        {
          'q': 'support.q_other_coin'.tr(),
          'a': 'support.a_other_coin'.tr()
        },
      ],
      'support.cat_data_security'.tr(): [
        {
          'q': 'support.q_privacy'.tr(),
          'a': 'support.a_privacy'.tr()
        },
      ],
    };
  }

  int _selectedCategoryIndex = 0;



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
                  const SizedBox(height: 56),
                  _buildCategories(context),
                  const SizedBox(height: 32),
                  _buildFaqList(context),
                  const SizedBox(height: 80),
                  const _ContactCard(),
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

  Widget _buildFaqList(BuildContext context) {
    final theme = Theme.of(context);
    final selectedCategory = _categories[_selectedCategoryIndex];
    final items = _faqData[selectedCategory] ?? [];

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
      ),
      child: Column(
        children: items.map((faq) {
          return Theme(
            data: theme.copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              title: Text('Q. ${faq['q']}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
              collapsedIconColor: theme.colorScheme.primary,
              iconColor: theme.colorScheme.primary,
              childrenPadding: const EdgeInsets.only(left: 24, right: 24, bottom: 24),
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      faq['a']!,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

// -----------------------------------------------------
// 1. Header (Search Box) Section
// -----------------------------------------------------
class _HeaderSection extends StatelessWidget {
  const _HeaderSection();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.of(context).size.width >= 768;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'support.help_center'.tr(),
          textAlign: TextAlign.center,
          style: theme.textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.w900,
            fontSize: isDesktop ? 56 : 38,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'support.help_center_desc'.tr(),
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 40),
        Container(
          constraints: const BoxConstraints(maxWidth: 600),
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainerHighest.withOpacity(0.5),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: theme.colorScheme.primary.withOpacity(0.3)),
          ),
          child: TextField(
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'support.search_hint'.tr(),
              hintStyle: TextStyle(color: theme.colorScheme.onSurfaceVariant),
              prefixIcon: Icon(Icons.search, color: theme.colorScheme.primary),
              suffixIcon: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.arrow_forward, color: Colors.black, size: 20),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            ),
          ),
        ),
      ],
    );
  }
}

// -----------------------------------------------------
// 2. Contact Support Card Section
// -----------------------------------------------------
class _ContactCard extends StatelessWidget {
  const _ContactCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.of(context).size.width >= 768;

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.colorScheme.primary.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withOpacity(0.05),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: EdgeInsets.all(isDesktop ? 48 : 32),
      child: isDesktop 
        ? Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(flex: 3, child: _buildText(theme)),
              const SizedBox(width: 48),
              Expanded(flex: 2, child: _buildAction(theme)),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildText(theme),
              const SizedBox(height: 32),
              _buildAction(theme),
            ],
          ),
    );
  }

  Widget _buildText(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.support_agent, color: theme.colorScheme.primary, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'support.need_more_help'.tr(), 
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'support.contact_us_desc'.tr(),
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildAction(ThemeData theme) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: const Color(0xFF2EA6D6), // Telegram Blue
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.telegram, color: Colors.white, size: 24),
              SizedBox(width: 8),
              Text(
                't.me/telegram_id_here',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.access_time, color: theme.colorScheme.onSurfaceVariant, size: 16),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                'support.operating_hours'.tr(),
                style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
