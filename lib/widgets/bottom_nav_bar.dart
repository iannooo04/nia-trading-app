import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  void _showTradingMenu(BuildContext context, ThemeData theme) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      elevation: 0,
      barrierColor: Colors.black54,
      builder: (context) {
        return Container(
          margin: EdgeInsets.only(
            left: 16, 
            right: 16, 
            bottom: 86 + MediaQuery.of(context).padding.bottom,
          ),
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF171d1c),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: theme.colorScheme.primary.withOpacity(0.15)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.5),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _NavItem(
                icon: Icons.show_chart,
                label: 'nav.manual'.tr(),
                isActive: selectedIndex == 2,
                theme: theme,
                onTap: () {
                  Navigator.pop(context);
                  onItemSelected(2);
                },
              ),
              _NavItem(
                icon: Icons.smart_toy,
                label: 'nav.auto'.tr(),
                isActive: selectedIndex == 3,
                theme: theme,
                onTap: () {
                  Navigator.pop(context);
                  onItemSelected(3);
                },
              ),
              _NavItem(
                icon: Icons.content_copy,
                label: 'nav.copy_trading'.tr(),
                isActive: selectedIndex == 4,
                theme: theme,
                onTap: () {
                  Navigator.pop(context);
                  onItemSelected(4);
                },
              ),
              _NavItem(
                icon: Icons.history,
                label: 'nav.history'.tr(),
                isActive: selectedIndex == 5,
                theme: theme,
                onTap: () {
                  Navigator.pop(context);
                  onItemSelected(5);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24.0)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20.0, sigmaY: 20.0),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF171d1c).withOpacity(0.7),
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.primary.withOpacity(0.06),
                blurRadius: 40,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0)
              .copyWith(bottom: MediaQuery.of(context).padding.bottom + 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.api, 
                label: 'nav.api'.tr(), 
                isActive: selectedIndex == 0, 
                onTap: () => onItemSelected(0), 
                theme: theme
              ),
              _NavItem(
                icon: Icons.settings_input_component, 
                label: 'nav.strategy'.tr(), 
                isActive: selectedIndex == 1, 
                onTap: () => onItemSelected(1), 
                theme: theme
              ),
              _NavItem(
                icon: Icons.swap_vert, 
                label: 'nav.trading'.tr(), 
                isActive: selectedIndex >= 2, 
                onTap: () => _showTradingMenu(context, theme), 
                theme: theme
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final ThemeData theme;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.theme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? theme.colorScheme.primary : theme.colorScheme.onSurface.withOpacity(0.4);
    
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 2.0),
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF1b2120) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 22),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(
                  fontSize: 9,
                  color: color,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
