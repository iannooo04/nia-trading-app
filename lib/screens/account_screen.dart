import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../theme/app_theme.dart';
import '../widgets/top_bar.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.of(context).size.width >= 768;

    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(80),
        child: TopBar(),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1024),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Text('account.title'.tr(), style: theme.textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  Text('account.subtitle'.tr(), style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                  const SizedBox(height: 64),
                  
                  // Layout
                  if (isDesktop)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 7, child: _buildLeftColumn(theme)),
                        const SizedBox(width: 32),
                        Expanded(flex: 5, child: _buildRightColumn(theme)),
                      ],
                    )
                  else
                    Column(
                      children: [
                        _buildLeftColumn(theme),
                        const SizedBox(height: 32),
                        _buildRightColumn(theme),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLeftColumn(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInviteCard(theme),
        const SizedBox(height: 32),
        _buildSectionTitle(theme, 'account.basic_info'.tr()),
        _buildBasicInfo(theme),
        const SizedBox(height: 32),
        _buildWithdrawalWallet(theme),
      ],
    );
  }

  Widget _buildRightColumn(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildGoogleOtp(theme),
        const SizedBox(height: 32),
        _buildSecurityCredentials(theme),
      ],
    );
  }

  Widget _buildSectionTitle(ThemeData theme, String title, {Widget? trailing}) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  Widget _buildInviteCard(ThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.diversity_3, color: theme.colorScheme.primary, size: 28),
              const SizedBox(width: 12),
              Text('account.invite'.tr(), style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'account.invite_desc'.tr(),
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [theme.colorScheme.primary, AppTheme.primaryContainer]),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('account.copy_link'.tr(), style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.onPrimary, fontWeight: FontWeight.bold)),
                const SizedBox(width: 8),
                Icon(Icons.content_copy, color: theme.colorScheme.onPrimary, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBasicInfo(ThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(4),
      child: Column(
        children: [
          _buildInfoRow(theme, 'account.account_id'.tr(), 'dldks3504'),
          const SizedBox(height: 1),
          _buildInfoRow(theme, 'account.email'.tr(), 'dldks3504@gmail.com'),
          const SizedBox(height: 1),
          _buildInfoRow(theme, 'account.full_name'.tr(), 'No Ian (노이안)'),
          const SizedBox(height: 1),
          Container(
            padding: const EdgeInsets.all(20),
            color: AppTheme.surfaceContainer,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 2,
                  child: Text('account.country'.tr(), style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant, fontSize: 10, letterSpacing: 2.0)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 3,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Flexible(
                        child: Text('South Korea (KR)', style: TextStyle(fontWeight: FontWeight.w500), overflow: TextOverflow.ellipsis),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.verified, color: theme.colorScheme.primary, size: 16),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(ThemeData theme, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: AppTheme.surfaceContainer,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child: Text(label, style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant, fontSize: 10, letterSpacing: 2.0)),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 3,
            child: Text(value, textAlign: TextAlign.right, style: const TextStyle(fontWeight: FontWeight.w500), overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }

  Widget _buildWithdrawalWallet(ThemeData theme) {
    return Column(
      children: [
        _buildSectionTitle(
          theme,
          'account.withdrawal_wallet'.tr(),
          trailing: _buildUnregisteredBadge(theme),
        ),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('account.wallet_address'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontSize: 10, letterSpacing: 2.0)),
              const SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppTheme.surfaceContainerLowest,
                  hintText: '0x...',
                  hintStyle: TextStyle(color: theme.colorScheme.onSurfaceVariant.withOpacity(0.3)),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                ),
                style: const TextStyle(fontFamily: 'monospace', fontSize: 14),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(6),
                ),
                alignment: Alignment.center,
                child: Text('account.register_wallet'.tr(), style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGoogleOtp(ThemeData theme) {
    return Column(
      children: [
        _buildSectionTitle(
          theme,
          'account.google_otp'.tr(),
          trailing: _buildUnregisteredBadge(theme),
        ),
        Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Container(
                width: 192,
                height: 192,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                child: Image.network('https://lh3.googleusercontent.com/aida-public/AB6AXuC4nFlqfj0y_N8K-hj4yyYIiwWlmvigj1TAnndq68PAEhRcW03dm74ycVE1cp85oJueKMnW7KHNmMjfi78k01BX8QcZlsaQl1tz95XAwpCZyXmAVXRrObgaR6sSk2ZU1EK6A6GhYLz3pg36ei4td1192K8spdfvRmbNFD-ih_s0eYf_qoJkJGXzb-PvHmTBs8kbIwrj1Lq8UPFX2PKxFv7rRPbrdfmYr_kWBmjCHvWN41tSIYnYJda_2bS2freu0sSlzv3ZBJ8rJjs'),
              ),
              const SizedBox(height: 24),
              Text('account.scan_qr'.tr(), style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              const SizedBox(height: 24),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('account.backup_key'.tr(), style: theme.textTheme.labelSmall?.copyWith(fontSize: 10, letterSpacing: 2.0)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text('6XYEMWWLH3JR4POQDKFBSZUHEYZMBOSH', style: TextStyle(color: theme.colorScheme.primary, fontSize: 12, fontFamily: 'monospace', letterSpacing: 2.0), softWrap: true),
                        ),
                        const SizedBox(width: 8),
                        Icon(Icons.content_copy, color: theme.colorScheme.onSurfaceVariant, size: 16),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [theme.colorScheme.primary, AppTheme.primaryContainer]),
                  borderRadius: BorderRadius.circular(6),
                ),
                alignment: Alignment.center,
                child: Text('account.complete_registration'.tr(), style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.onPrimary, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSecurityCredentials(ThemeData theme) {
    return Column(
      children: [
        _buildSectionTitle(theme, 'account.security_credentials'.tr()),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPasswordField(theme, 'account.current_password'.tr()),
              const SizedBox(height: 16),
              _buildPasswordField(theme, 'account.new_password'.tr()),
              const SizedBox(height: 16),
              _buildPasswordField(theme, 'account.confirm_password'.tr()),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(6),
                ),
                alignment: Alignment.center,
                child: Text('account.update_credentials'.tr(), style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField(ThemeData theme, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.labelSmall?.copyWith(fontSize: 10, letterSpacing: 2.0)),
        const SizedBox(height: 8),
        TextField(
          obscureText: true,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppTheme.surfaceContainerLowest,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: BorderSide.none),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildUnregisteredBadge(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.errorContainer.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text('account.unregistered'.tr().toUpperCase(), style: TextStyle(color: theme.colorScheme.error, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }
}
