import 'package:flutter/material.dart';
import '../../screens/about_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../theme/app_theme.dart';
import '../top_bar.dart';

class ManualTopBar extends StatelessWidget implements PreferredSizeWidget {
  const ManualTopBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(64.0);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;
    
    return AppBar(
      backgroundColor: AppTheme.surfaceContainerLow, 
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      titleSpacing: 24,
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
        if (isDesktop) ...[
          _NavTextButton(label: 'manual.markets'.tr(), isActive: false),
          const SizedBox(width: 16),
          _NavTextButton(label: 'manual.terminal'.tr(), isActive: true),
          const SizedBox(width: 16),
          _NavTextButton(label: 'manual.portfolio'.tr(), isActive: false),
          const SizedBox(width: 24),
        ],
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

class _NavTextButton extends StatelessWidget {
  final String label;
  final bool isActive;

  const _NavTextButton({required this.label, required this.isActive});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextButton(
      onPressed: () {},
      style: TextButton.styleFrom(
        foregroundColor: isActive ? theme.colorScheme.primary : theme.colorScheme.onSurface,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontFamily: 'Manrope',
        ),
      ),
    );
  }
}
