import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:ntp/ntp.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A server-synced clock that derives current time from device time + persisted NTP offset.
/// - Syncs once on app launch and once on every resume (foreground).
/// - Persists the last known offset to survive cold starts.
/// - Use nowUtc()/nowLocal() everywhere instead of DateTime.now().
class FAClock with WidgetsBindingObserver {
  static const _prefsKeyOffsetMs = 'app_clock_offset_ms';
  static const _prefsKeyLastSync = 'app_clock_last_sync_epoch_ms';

  Duration _offset = Duration.zero;
  bool _isSyncing = false;
  DateTime? _lastSyncAt;

  /// Initialize: load saved offset and register for lifecycle callbacks.
  Future<void> init() async {
    WidgetsBinding.instance.addObserver(this);

    final prefs = await SharedPreferences.getInstance();
    final savedMs = prefs.getInt(_prefsKeyOffsetMs);
    if (savedMs != null) {
      _offset = Duration(milliseconds: savedMs);
    }
    final lastSyncEpoch = prefs.getInt(_prefsKeyLastSync);
    if (lastSyncEpoch != null) {
      _lastSyncAt =
          DateTime.fromMillisecondsSinceEpoch(lastSyncEpoch, isUtc: true);
    }

    // Perform a first sync once at startup.
    await syncOffsetOnce();
  }

  /// Must be called on shutdown if you manually manage the instance.
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
  }

  /// Lifecycle: sync exactly once upon resuming to foreground.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Fire and forget; guarded to run only once per resume.
      unawaited(syncOffsetOnce());
    }
  }

  /// Public API: returns server-trustable "now" based on last known NTP offset.
  DateTime nowUtc() => DateTime.now().toUtc().add(_offset);

  DateTime nextMidnight() {
    final now = nowUtc();
    return DateTime.utc(now.year, now.month, now.day + 1);
  }

  /// For display only; logic/storage should use UTC.
  DateTime nowLocal() => nowUtc().toLocal();

  /// Explicit manual sync if needed (button, settings, etc).
  Future<void> forceSync() => _syncOffset(invalidateGuards: true);

  /// Internal: syncs once (guarded) on lifecycle points.
  Future<void> syncOffsetOnce() => _syncOffset();

  Future<void> _syncOffset({bool invalidateGuards = false}) async {
    if (_isSyncing) return;
    _isSyncing = true;
    try {
      // Optional: throttle if you *don’t* want to resync too frequently.
      // If you truly want every resume, keep this disabled.
      // if (!invalidateGuards && _lastSyncAt != null) {
      //   final since = DateTime.now().toUtc().difference(_lastSyncAt!);
      //   if (since < const Duration(seconds: 1)) return;
      // }

      // Ask NTP for trusted time.
      final ntpNow = await NTP.now(); // already a trusted DateTime (local tz)
      final ntpUtc = ntpNow.toUtc();
      final deviceUtc = DateTime.now().toUtc();

      final newOffset = ntpUtc.difference(deviceUtc);
      _offset = newOffset;

      // Persist for next cold start.
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_prefsKeyOffsetMs, _offset.inMilliseconds);
      _lastSyncAt = DateTime.now().toUtc();
      await prefs.setInt(
        _prefsKeyLastSync,
        _lastSyncAt!.millisecondsSinceEpoch,
      );
    } catch (_) {
      // Keep previous offset on failure; you can log/telemetry here if needed.
    } finally {
      _isSyncing = false;
    }
  }
}
