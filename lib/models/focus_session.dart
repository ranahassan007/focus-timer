/// One completed focus or break round stored in SQLite.
class FocusSession {
  const FocusSession({
    this.id,
    required this.mode,
    required this.plannedSeconds,
    required this.completedAt,
  });

  final int? id;

  /// `work` or `break`
  final String mode;
  final int plannedSeconds;
  final DateTime completedAt;

  bool get isWork => mode == 'work';

  int get plannedMinutes => plannedSeconds ~/ 60;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'mode': mode,
      'planned_seconds': plannedSeconds,
      'completed_at': completedAt.toIso8601String(),
    };
  }

  factory FocusSession.fromMap(Map<String, dynamic> map) {
    return FocusSession(
      id: map['id'] as int?,
      mode: map['mode'] as String,
      plannedSeconds: map['planned_seconds'] as int,
      completedAt: DateTime.parse(map['completed_at'] as String),
    );
  }
}
