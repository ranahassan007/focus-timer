import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../database/focus_database.dart';
import '../models/focus_session.dart';
import '../theme/app_theme.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late Future<List<FocusSession>> _future;

  @override
  void initState() {
    super.initState();
    _future = FocusDatabase.instance.getAllSessions();
  }

  Future<void> _refresh() async {
    setState(() {
      _future = FocusDatabase.instance.getAllSessions();
    });
    await _future;
  }

  Future<void> _clear() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear history?'),
        content: const Text('This deletes every saved session from the database.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await FocusDatabase.instance.clearAll();
    await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM d · HH:mm');

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Session history',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: 'Clear database',
            onPressed: _clear,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: FutureBuilder<List<FocusSession>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Could not load sessions:\n${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final sessions = snapshot.data ?? const <FocusSession>[];
          if (sessions.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text(
                  'No sessions yet.\nFinish a focus or break round to save it in SQLite.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: FocusColors.muted, height: 1.4),
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              itemCount: sessions.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final session = sessions[index];
                return Card(
                  color: Colors.white.withValues(alpha: 0.8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: session.isWork
                          ? FocusColors.pine
                          : FocusColors.lime,
                      foregroundColor: session.isWork
                          ? const Color(0xFFEEF8D8)
                          : FocusColors.ink,
                      child: Icon(
                        session.isWork ? Icons.timer : Icons.coffee,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      session.isWork ? 'Focus block' : 'Break',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(dateFormat.format(session.completedAt)),
                    trailing: Text(
                      '${session.plannedMinutes} min',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: FocusColors.pine,
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
