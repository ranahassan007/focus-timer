import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../database/focus_database.dart';
import '../models/focus_session.dart';
import '../services/settings_service.dart';
import '../theme/app_theme.dart';
import '../widgets/app_drawer.dart';
import '../widgets/brand_logo.dart';
import '../widgets/timer_ring.dart';
import 'history_screen.dart';

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  static const workPresets = [15, 25, 45];
  static const breakPresets = [5, 10];

  final _settings = SettingsService.instance;

  bool _isWork = true;
  bool _running = false;
  int _workMinutes = 25;
  int _breakMinutes = 5;
  late int _secondsLeft;
  int _completedWorkRounds = 0;
  int _todayFocusSeconds = 0;
  bool _ready = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _secondsLeft = _workMinutes * 60;
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    await _settings.load();
    _workMinutes = _settings.defaultWorkMinutes;
    _breakMinutes = _settings.defaultBreakMinutes;
    _secondsLeft = _totalSeconds;
    await _loadStats();
    if (!mounted) return;
    setState(() => _ready = true);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadStats() async {
    final today = await FocusDatabase.instance.totalWorkSecondsToday();
    final rounds = await FocusDatabase.instance.countWorkSessions();
    if (!mounted) return;
    setState(() {
      _todayFocusSeconds = today;
      _completedWorkRounds = rounds;
    });
  }

  Future<void> _reloadSettings() async {
    await _settings.load();
    if (_running) return;
    setState(() {
      _workMinutes = _settings.defaultWorkMinutes;
      _breakMinutes = _settings.defaultBreakMinutes;
      _secondsLeft = _totalSeconds;
    });
  }

  int get _totalSeconds =>
      (_isWork ? _workMinutes : _breakMinutes) * 60;

  double get _progress {
    if (_totalSeconds == 0) return 0;
    return (_totalSeconds - _secondsLeft) / _totalSeconds;
  }

  double get _goalProgress {
    final goalSeconds = _settings.dailyGoalMinutes * 60;
    if (goalSeconds <= 0) return 0;
    return (_todayFocusSeconds / goalSeconds).clamp(0.0, 1.0);
  }

  String _format(int total) {
    final m = (total ~/ 60).toString().padLeft(2, '0');
    final s = (total % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void _applyPreset({int? work, int? breakMinutes}) {
    _timer?.cancel();
    setState(() {
      _running = false;
      if (work != null) _workMinutes = work;
      if (breakMinutes != null) _breakMinutes = breakMinutes;
      _secondsLeft = _totalSeconds;
    });
  }

  void _adjustMinutes(int delta) {
    if (_running) return;
    setState(() {
      if (_isWork) {
        _workMinutes = (_workMinutes + delta).clamp(1, 90);
      } else {
        _breakMinutes = (_breakMinutes + delta).clamp(1, 30);
      }
      _secondsLeft = _totalSeconds;
    });
  }

  void _toggle() {
    if (_running) {
      _timer?.cancel();
      setState(() => _running = false);
      return;
    }
    setState(() => _running = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _reset() {
    _timer?.cancel();
    setState(() {
      _running = false;
      _secondsLeft = _totalSeconds;
    });
  }

  void _switchMode() {
    _timer?.cancel();
    setState(() {
      _running = false;
      _isWork = !_isWork;
      _secondsLeft = _totalSeconds;
    });
  }

  Future<void> _tick() async {
    if (_secondsLeft > 1) {
      setState(() => _secondsLeft -= 1);
      return;
    }

    _timer?.cancel();
    final finishedMode = _isWork ? 'work' : 'break';
    final planned = _totalSeconds;

    await FocusDatabase.instance.insertSession(
      FocusSession(
        mode: finishedMode,
        plannedSeconds: planned,
        completedAt: DateTime.now(),
      ),
    );

    if (_settings.vibrateOnComplete) {
      await HapticFeedback.heavyImpact();
    }

    if (!mounted) return;

    setState(() {
      _running = false;
      _isWork = !_isWork;
      _secondsLeft = _totalSeconds;
    });
    await _loadStats();

    if (!mounted) return;

    if (_settings.showCompleteSnackbar) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            finishedMode == 'work'
                ? 'Focus block saved. Break time!'
                : 'Break saved. Ready for another focus block.',
          ),
        ),
      );
    }

    if (_settings.autoStartNext) {
      setState(() => _running = true);
      _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(onSettingsChanged: _reloadSettings),
      appBar: AppBar(
        title: const Row(
          children: [
            BrandIconMark(size: 28),
            SizedBox(width: 10),
            Text(
              'Focus Timer',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Session history',
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );
              await _loadStats();
            },
            icon: const Icon(Icons.history),
          ),
        ],
      ),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                children: [
                  Text(
                    'INTERVALS · STATE · PROGRESS · SQLITE',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: FocusColors.pine.withValues(alpha: 0.7),
                          letterSpacing: 1.4,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Open the menu for Settings, How to use, Benefits, and About.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: FocusColors.muted,
                        ),
                  ),
                  const SizedBox(height: 16),
                  _DailyGoalCard(
                    progress: _goalProgress,
                    todayMinutes: _todayFocusSeconds ~/ 60,
                    goalMinutes: _settings.dailyGoalMinutes,
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: TimerRing(
                      progress: _progress,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _isWork ? 'FOCUS BLOCK' : 'SHORT BREAK',
                            style: const TextStyle(
                              letterSpacing: 1.8,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                              color: FocusColors.pine,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _format(_secondsLeft),
                            style: const TextStyle(
                              fontSize: 56,
                              fontWeight: FontWeight.w800,
                              color: FocusColors.ink,
                              letterSpacing: -1,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${(_progress * 100).clamp(0, 100).toStringAsFixed(0)}% complete',
                            style: const TextStyle(color: FocusColors.muted),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      OutlinedButton(
                        onPressed: _running ? null : () => _adjustMinutes(-1),
                        child: const Text('-1 min'),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton(
                        onPressed: _running ? null : () => _adjustMinutes(1),
                        child: const Text('+1 min'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: _progress,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(8),
                    color: FocusColors.pine,
                    backgroundColor: FocusColors.pine.withValues(alpha: 0.12),
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: [
                      FilledButton(
                        onPressed: _toggle,
                        child: Text(_running ? 'Pause' : 'Start'),
                      ),
                      OutlinedButton(
                        onPressed: _reset,
                        child: const Text('Reset'),
                      ),
                      TextButton(
                        onPressed: _switchMode,
                        child: Text(
                          _isWork ? 'Switch to break' : 'Switch to focus',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Text(
                    'Focus length',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: workPresets.map((minutes) {
                      final selected = _workMinutes == minutes;
                      return ChoiceChip(
                        label: Text('$minutes min'),
                        selected: selected,
                        selectedColor: FocusColors.pine,
                        labelStyle: TextStyle(
                          color: selected
                              ? const Color(0xFFEEF8D8)
                              : FocusColors.ink,
                          fontWeight: FontWeight.w600,
                        ),
                        onSelected: _running
                            ? null
                            : (_) => _applyPreset(work: minutes),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Break length',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: breakPresets.map((minutes) {
                      final selected = _breakMinutes == minutes;
                      return ChoiceChip(
                        label: Text('$minutes min'),
                        selected: selected,
                        selectedColor: FocusColors.lime,
                        labelStyle: const TextStyle(
                          color: FocusColors.ink,
                          fontWeight: FontWeight.w600,
                        ),
                        onSelected: _running
                            ? null
                            : (_) => _applyPreset(breakMinutes: minutes),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 28),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: FocusColors.pine,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _stat(
                            'Saved focus rounds',
                            '$_completedWorkRounds',
                          ),
                        ),
                        Expanded(
                          child: _stat(
                            'Focus today',
                            '${_todayFocusSeconds ~/ 60} min',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _stat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: const Color(0xFFEEF8D8).withValues(alpha: 0.7),
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            color: FocusColors.lime,
            fontSize: 28,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _DailyGoalCard extends StatelessWidget {
  const _DailyGoalCard({
    required this.progress,
    required this.todayMinutes,
    required this.goalMinutes,
  });

  final double progress;
  final int todayMinutes;
  final int goalMinutes;

  @override
  Widget build(BuildContext context) {
    final remaining = (goalMinutes - todayMinutes).clamp(0, goalMinutes);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: FocusColors.pine.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Daily focus goal',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            '$todayMinutes / $goalMinutes min'
            '${remaining == 0 ? ' · Goal reached!' : ' · $remaining min left'}',
            style: const TextStyle(color: FocusColors.muted),
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            borderRadius: BorderRadius.circular(8),
            color: FocusColors.lime,
            backgroundColor: FocusColors.pine.withValues(alpha: 0.12),
          ),
        ],
      ),
    );
  }
}
