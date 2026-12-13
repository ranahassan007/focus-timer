import 'package:flutter/material.dart';

import '../screens/about_screen.dart';
import '../screens/benefits_screen.dart';
import '../screens/history_screen.dart';
import '../screens/how_to_use_screen.dart';
import '../screens/settings_screen.dart';
import '../theme/app_theme.dart';
import 'brand_logo.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, this.onSettingsChanged});

  final VoidCallback? onSettingsChanged;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: FocusColors.pine),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const BrandIconMark(size: 56),
                  const SizedBox(height: 12),
                  const Text(
                    'Focus Timer',
                    style: TextStyle(
                      color: Color(0xFFEEF8D8),
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'by RHproductions',
                    style: TextStyle(
                      color: FocusColors.lime.withValues(alpha: 0.95),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            _item(
              context,
              icon: Icons.timer_outlined,
              label: 'Timer',
              onTap: () => Navigator.pop(context),
            ),
            _item(
              context,
              icon: Icons.history,
              label: 'Session history',
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const HistoryScreen()),
                );
              },
            ),
            _item(
              context,
              icon: Icons.settings_outlined,
              label: 'Settings',
              onTap: () async {
                Navigator.pop(context);
                await Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                );
                onSettingsChanged?.call();
              },
            ),
            const Divider(),
            _item(
              context,
              icon: Icons.menu_book_outlined,
              label: 'How to use',
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const HowToUseScreen()),
                );
              },
            ),
            _item(
              context,
              icon: Icons.favorite_outline,
              label: 'Benefits',
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const BenefitsScreen()),
                );
              },
            ),
            _item(
              context,
              icon: Icons.info_outline,
              label: 'About',
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AboutScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: FocusColors.pine),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      onTap: onTap,
    );
  }
}
