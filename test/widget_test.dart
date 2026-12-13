import 'package:flutter_test/flutter_test.dart';
import 'package:focus_timer/models/focus_session.dart';
import 'package:focus_timer/services/settings_service.dart';

void main() {
  test('FocusSession maps to and from database rows', () {
    final session = FocusSession(
      id: 1,
      mode: 'work',
      plannedSeconds: 25 * 60,
      completedAt: DateTime(2026, 12, 12, 21, 0),
    );

    final map = session.toMap();
    final restored = FocusSession.fromMap(map);

    expect(restored.id, 1);
    expect(restored.mode, 'work');
    expect(restored.plannedMinutes, 25);
    expect(restored.isWork, isTrue);
  });

  test('SettingsService has sensible defaults before load', () {
    final settings = SettingsService.instance;
    expect(settings.defaultWorkMinutes, greaterThan(0));
    expect(settings.dailyGoalMinutes, greaterThan(0));
  });
}
