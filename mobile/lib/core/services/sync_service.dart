import 'dart:async';
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';

import '../database/database.dart';
import '../database/daos/sync_dao.dart';
import '../models/sync_progress.dart';
import 'auth_service.dart';
import 'video_path_resolver.dart';

const _lastSyncKey = 'last_sync_at';

class SyncService {
  final AuthService authService;
  final SyncDao syncDao;
  final AppDatabase db;
  final SharedPreferences prefs;

  final _progressController = StreamController<SyncProgress>.broadcast();
  Stream<SyncProgress> get progressStream => _progressController.stream;

  bool _syncing = false;

  SyncService({
    required this.authService,
    required this.syncDao,
    required this.db,
    required this.prefs,
  });

  DateTime? get lastSyncAt {
    final ms = prefs.getInt(_lastSyncKey);
    return ms != null ? DateTime.fromMillisecondsSinceEpoch(ms) : null;
  }

  /// Run a full sync cycle: push local → pull remote.
  Future<void> sync() async {
    if (_syncing) return;
    _syncing = true;
    try {
      _emit(const SyncProgress(phase: SyncProgressPhase.authenticating));
      // TODO: Implement Firebase sync logic
    } finally {
      _syncing = false;
    }
  }

  Future<int> reconcileMoveLearningStates() async {
    return 0; // TODO: Implement for Firebase
  }

  Future<void> seedInitialSync() async {
    // TODO: Implement for Firebase
  }

  void _emit(SyncProgress progress) {
    _progressController.add(progress);
  }
}

// Temporary shim to fix enum mismatch for now
class SyncProgressPhase {
  static const authenticating = SyncPhase.authenticating;
}
