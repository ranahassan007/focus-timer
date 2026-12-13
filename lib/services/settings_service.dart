import 'package:shared_preferences/shared_preferences.dart';

/// Persisted user preferences for Focus Timer.
class SettingsService {
  SettingsService._();
  static final SettingsService instance = SettingsService._();

  static const _workKey = 'default_work_minutes';
  static const _breakKey = 'default_break_minutes';
  static const _goalKey = 'daily_goal_minutes';
  static const _autoStartKey = 'auto_start_next';
  static const _vibrateKey = 'vibrate_on_complete';
  static const _soundHintKey = 'show_complete_snackbar';

  int defaultWorkMinutes = 25;
  int defaultBreakMinutes = 5;
  int dailyGoalMinutes = 100;
  bool autoStartNext = false;
  bool vibrateOnComplete = true;
  bool showCompleteSnackbar = true;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    defaultWorkMinutes = prefs.getInt(_workKey) ?? 25;
    defaultBreakMinutes = prefs.getInt(_breakKey) ?? 5;
    dailyGoalMinutes = prefs.getInt(_goalKey) ?? 100;
    autoStartNext = prefs.getBool(_autoStartKey) ?? false;
    vibrateOnComplete = prefs.getBool(_vibrateKey) ?? true;
    showCompleteSnackbar = prefs.getBool(_soundHintKey) ?? true;
  }

  Future<void> save({
    int? work,
    int? breakMinutes,
    int? goal,
    bool? autoStart,
    bool? vibrate,
    bool? snackbar,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    if (work != null) {
      defaultWorkMinutes = work;
      await prefs.setInt(_workKey, work);
    }
    if (breakMinutes != null) {
      defaultBreakMinutes = breakMinutes;
      await prefs.setInt(_breakKey, breakMinutes);
    }
    if (goal != null) {
      dailyGoalMinutes = goal;
      await prefs.setInt(_goalKey, goal);
    }
    if (autoStart != null) {
      autoStartNext = autoStart;
      await prefs.setBool(_autoStartKey, autoStart);
    }
    if (vibrate != null) {
      vibrateOnComplete = vibrate;
      await prefs.setBool(_vibrateKey, vibrate);
    }
    if (snackbar != null) {
      showCompleteSnackbar = snackbar;
      await prefs.setBool(_soundHintKey, snackbar);
    }
  }
}
