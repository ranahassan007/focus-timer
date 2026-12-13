import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/focus_session.dart';

/// Local SQLite database for completed Focus Timer sessions.
class FocusDatabase {
  FocusDatabase._();
  static final FocusDatabase instance = FocusDatabase._();

  static const _dbName = 'focus_timer.db';
  static const _table = 'sessions';
  static const _version = 1;

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return openDatabase(
      path,
      version: _version,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_table (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            mode TEXT NOT NULL,
            planned_seconds INTEGER NOT NULL,
            completed_at TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<FocusSession> insertSession(FocusSession session) async {
    final db = await database;
    final id = await db.insert(_table, session.toMap()..remove('id'));
    return FocusSession(
      id: id,
      mode: session.mode,
      plannedSeconds: session.plannedSeconds,
      completedAt: session.completedAt,
    );
  }

  Future<List<FocusSession>> getAllSessions() async {
    final db = await database;
    final rows = await db.query(
      _table,
      orderBy: 'completed_at DESC',
    );
    return rows.map(FocusSession.fromMap).toList();
  }

  Future<int> totalWorkSecondsToday() async {
    final db = await database;
    final start = DateTime.now();
    final dayStart = DateTime(start.year, start.month, start.day);
    final rows = await db.query(
      _table,
      columns: ['planned_seconds'],
      where: "mode = ? AND completed_at >= ?",
      whereArgs: ['work', dayStart.toIso8601String()],
    );
    var total = 0;
    for (final row in rows) {
      total += row['planned_seconds'] as int;
    }
    return total;
  }

  Future<int> countWorkSessions() async {
    final db = await database;
    final result = await db.rawQuery(
      "SELECT COUNT(*) AS c FROM $_table WHERE mode = 'work'",
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<void> clearAll() async {
    final db = await database;
    await db.delete(_table);
  }

  Future<void> close() async {
    final db = _db;
    _db = null;
    await db?.close();
  }
}
