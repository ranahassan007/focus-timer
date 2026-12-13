import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BenefitsScreen extends StatelessWidget {
  const BenefitsScreen({super.key});

  static const benefits = [
    (
      Icons.psychology_outlined,
      'Deeper concentration',
      'Short, timed blocks reduce multitasking and help your brain stay on one task.',
    ),
    (
      Icons.battery_charging_full,
      'Less mental fatigue',
      'Planned breaks prevent burnout and keep energy steadier through the day.',
    ),
    (
      Icons.trending_up,
      'Measurable progress',
      'Saved sessions and daily goals show how much real focus time you completed.',
    ),
    (
      Icons.schedule,
      'Better time awareness',
      'A visible timer makes long tasks feel manageable and easier to start.',
    ),
    (
      Icons.self_improvement,
      'Healthier work rhythm',
      'Alternating focus and rest supports eyes, posture, and stress recovery.',
    ),
    (
      Icons.school_outlined,
      'Great for study & coding',
      'Ideal for DigiSkills practice, exams, assignments, and software projects.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Benefits',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          Text(
            'Why Focus Timer helps',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Small, repeated focus sessions beat irregular long hours of distracted work.',
            style: TextStyle(color: FocusColors.muted, height: 1.4),
          ),
          const SizedBox(height: 18),
          ...benefits.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                color: Colors.white.withValues(alpha: 0.85),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: FocusColors.pine,
                    foregroundColor: FocusColors.lime,
                    child: Icon(item.$1),
                  ),
                  title: Text(
                    item.$2,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      item.$3,
                      style: const TextStyle(height: 1.35),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
