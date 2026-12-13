import 'package:flutter/material.dart';

import '../services/settings_service.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _settings = SettingsService.instance;
  bool _ready = false;

  late int _work;
  late int _break;
  late int _goal;
  late bool _autoStart;
  late bool _vibrate;
  late bool _snackbar;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await _settings.load();
    setState(() {
      _work = _settings.defaultWorkMinutes;
      _break = _settings.defaultBreakMinutes;
      _goal = _settings.dailyGoalMinutes;
      _autoStart = _settings.autoStartNext;
      _vibrate = _settings.vibrateOnComplete;
      _snackbar = _settings.showCompleteSnackbar;
      _ready = true;
    });
  }

  Future<void> _persist() async {
    await _settings.save(
      work: _work,
      breakMinutes: _break,
      goal: _goal,
      autoStart: _autoStart,
      vibrate: _vibrate,
      snackbar: _snackbar,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Settings saved')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          TextButton(
            onPressed: _ready ? _persist : null,
            child: const Text('Save'),
          ),
        ],
      ),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                const _SectionTitle('Default intervals'),
                _StepperTile(
                  title: 'Focus length',
                  valueLabel: '$_work min',
                  onMinus: () => setState(() => _work = (_work - 5).clamp(5, 90)),
                  onPlus: () => setState(() => _work = (_work + 5).clamp(5, 90)),
                ),
                _StepperTile(
                  title: 'Break length',
                  valueLabel: '$_break min',
                  onMinus: () =>
                      setState(() => _break = (_break - 1).clamp(1, 30)),
                  onPlus: () =>
                      setState(() => _break = (_break + 1).clamp(1, 30)),
                ),
                const SizedBox(height: 16),
                const _SectionTitle('Goals & behavior'),
                _StepperTile(
                  title: 'Daily focus goal',
                  valueLabel: '$_goal min',
                  onMinus: () =>
                      setState(() => _goal = (_goal - 10).clamp(20, 480)),
                  onPlus: () =>
                      setState(() => _goal = (_goal + 10).clamp(20, 480)),
                ),
                SwitchListTile(
                  title: const Text('Auto-start next block'),
                  subtitle: const Text(
                    'When a round ends, automatically start the next mode',
                  ),
                  value: _autoStart,
                  activeColor: FocusColors.pine,
                  onChanged: (v) => setState(() => _autoStart = v),
                ),
                SwitchListTile(
                  title: const Text('Vibrate when a round ends'),
                  value: _vibrate,
                  activeColor: FocusColors.pine,
                  onChanged: (v) => setState(() => _vibrate = v),
                ),
                SwitchListTile(
                  title: const Text('Show completion message'),
                  value: _snackbar,
                  activeColor: FocusColors.pine,
                  onChanged: (v) => setState(() => _snackbar = v),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: _persist,
                  child: const Text('Save settings'),
                ),
              ],
            ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          color: FocusColors.pine,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.2,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _StepperTile extends StatelessWidget {
  const _StepperTile({
    required this.title,
    required this.valueLabel,
    required this.onMinus,
    required this.onPlus,
  });

  final String title;
  final String valueLabel;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white.withValues(alpha: 0.8),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(valueLabel),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(onPressed: onMinus, icon: const Icon(Icons.remove)),
            IconButton(onPressed: onPlus, icon: const Icon(Icons.add)),
          ],
        ),
      ),
    );
  }
}
