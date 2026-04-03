import 'package:flutter/material.dart';
import '../screens/account_screen.dart';
import '../screens/notice_screen.dart';
import '../screens/about_screen.dart';
import '../screens/guide_screen.dart';
import '../screens/success_screen.dart';
import '../screens/support_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import '../theme/app_theme.dart';
import '../screens/language_screen.dart';

class TopBar extends StatelessWidget implements PreferredSizeWidget {
  const TopBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(64.0);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return AppBar(
      backgroundColor: theme.colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      leading: Navigator.canPop(context) 
          ? IconButton(
              icon: Icon(Icons.arrow_back_ios_new, color: theme.colorScheme.onSurface),
              onPressed: () => Navigator.pop(context),
            )
          : null,
      title: GestureDetector(
        onTap: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const AboutScreen()),
            (route) => false,
          );
        },
        child: Image.asset('assets/images/logo.png', height: 28),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: IconButton(
            icon: Icon(
              Icons.menu,
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  fullscreenDialog: true,
                  builder: (context) => const FullScreenMenu(),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class FullScreenMenu extends StatelessWidget {
  const FullScreenMenu({super.key});

  Widget _buildMenuItem(BuildContext context, String title, IconData icon, VoidCallback? onTap) {
    final theme = Theme.of(context);
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: theme.colorScheme.primary, size: 24),
      ),
      title: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
      ),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5)),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: theme.colorScheme.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            _buildMenuItem(context, 'menu.account'.tr(), Icons.person_outline, () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const AccountScreen()));
            }),
            _buildMenuItem(context, 'menu.language'.tr(), Icons.language, () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const LanguageScreen()));
            }),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Divider(color: theme.colorScheme.outline.withOpacity(0.1)),
            ),
            _buildMenuItem(context, 'menu.notice'.tr(), Icons.campaign_outlined, () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const NoticeScreen()));
            }),
            _buildMenuItem(context, 'menu.about'.tr(), Icons.info_outline, () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const AboutScreen()));
            }),
            _buildMenuItem(context, 'menu.guide'.tr(), Icons.smart_toy_outlined, () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const GuideScreen()));
            }),
            _buildMenuItem(context, 'menu.success'.tr(), Icons.emoji_events_outlined, () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const SuccessScreen()));
            }),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Divider(color: theme.colorScheme.outline.withOpacity(0.1)),
            ),
            _buildMenuItem(context, 'menu.support'.tr(), Icons.support_agent, () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const SupportScreen()));
            }),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}
