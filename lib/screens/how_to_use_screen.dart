import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class HowToUseScreen extends StatelessWidget {
  const HowToUseScreen({super.key});

  static const steps = [
    (
      '01',
      'Pick your focus length',
      'Use 15, 25, or 45 minutes on the timer, or set your default in Settings.',
    ),
    (
      '02',
      'Start a focus block',
      'Tap Start and stay with one task until the ring completes. Pause anytime.',
    ),
    (
      '03',
      'Take a short break',
      'When focus ends, the app switches to break mode. Stretch, drink water, rest your eyes.',
    ),
    (
      '04',
      'Check your history',
      'Open Session history from the menu to see every round saved in the SQLite database.',
    ),
    (
      '05',
      'Tune Settings',
      'Set your daily goal, auto-start, and vibration so the app matches how you work.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'How to use',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          Text(
            'Use Focus Timer in five simple steps',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: FocusColors.ink,
                ),
          ),
          const SizedBox(height: 8),
          const Text(
            'The goal is one clear block of work, then a real break — repeat.',
            style: TextStyle(color: FocusColors.muted, height: 1.4),
          ),
          const SizedBox(height: 20),
          ...steps.map(
            (step) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: FocusColors.pine.withValues(alpha: 0.12),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      step.$1,
                      style: const TextStyle(
                        color: FocusColors.pine,
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            step.$2,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            step.$3,
                            style: const TextStyle(
                              color: FocusColors.muted,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
