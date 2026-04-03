import 'package:flutter/material.dart';
import '../../screens/about_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../theme/app_theme.dart';
import '../top_bar.dart';

class StrategyTopBar extends StatelessWidget implements PreferredSizeWidget {
  const StrategyTopBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(64.0);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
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
