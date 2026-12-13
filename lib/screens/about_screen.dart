import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';
import '../widgets/brand_logo.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const studio = 'RHproductions';
  static const email = 'ranahassan007@yahoo.com';

  Future<void> _mail(BuildContext context) async {
    final uri = Uri(
      scheme: 'mailto',
      path: email,
      query: 'subject=Focus Timer feedback',
    );
    final ok = await launchUrl(uri);
    if (!context.mounted) return;
    if (!ok) {
      await Clipboard.setData(const ClipboardData(text: email));
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email copied: $email')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'About',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: FocusColors.pine,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BrandIconMark(size: 72),
                SizedBox(height: 16),
                Text(
                  'Focus Timer',
                  style: TextStyle(
                    color: Color(0xFFEEF8D8),
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Intervals · progress UI · SQLite history',
                  style: TextStyle(color: FocusColors.lime),
                ),
                SizedBox(height: 16),
                Text(
                  'Version 1.2.0',
                  style: TextStyle(color: Color(0xFFEEF8D8)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: const BrandLogo(height: 88),
          ),
          const SizedBox(height: 20),
          const Text(
            'Developer',
            style: TextStyle(
              color: FocusColors.pine,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: Colors.white.withValues(alpha: 0.85),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: FocusColors.pine,
                foregroundColor: FocusColors.lime,
                child: Text('RH', style: TextStyle(fontWeight: FontWeight.w800)),
              ),
              title: const Text(
                studio,
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              subtitle: const Text(email),
              trailing: IconButton(
                tooltip: 'Email developer',
                onPressed: () => _mail(context),
                icon: const Icon(Icons.email_outlined),
              ),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => _mail(context),
            icon: const Icon(Icons.mail_outline),
            label: const Text('Contact $studio'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () async {
              await Clipboard.setData(const ClipboardData(text: email));
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Copied $email')),
                );
              }
            },
            icon: const Icon(Icons.copy),
            label: const Text('Copy email'),
          ),
          const SizedBox(height: 24),
          const Text(
            'About this app',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
          ),
          const SizedBox(height: 8),
          const Text(
            'Focus Timer helps students and builders complete deep work in timed blocks, '
            'track finished sessions in a local database, and build a healthier study rhythm. '
            'Built with Flutter & Dart for Android practice projects.',
            style: TextStyle(color: FocusColors.muted, height: 1.45),
          ),
        ],
      ),
    );
  }
}
