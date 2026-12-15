import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists notice read states locally using [SharedPreferences].
class LocalStorageService {
  LocalStorageService(this._prefs);

  final SharedPreferences _prefs;
  static const String _readIdsKey = 'read_notice_ids';

  Set<String> getReadNoticeIds() {
    final list = _prefs.getStringList(_readIdsKey) ?? const <String>[];
    return list.toSet();
  }

  Future<void> saveReadNoticeIds(Set<String> ids) async {
    await _prefs.setStringList(_readIdsKey, ids.toList());
  }

  Future<void> markNoticeRead(String id) async {
    final ids = getReadNoticeIds()..add(id);
    await saveReadNoticeIds(ids);
  }

  Future<void> markNoticeUnread(String id) async {
    final ids = getReadNoticeIds()..remove(id);
    await saveReadNoticeIds(ids);
  }
}

/// Must be overridden in [ProviderScope] at app startup with an initialized
/// [SharedPreferences] instance, or overridden in tests.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in ProviderScope',
  );
});

final localStorageProvider = Provider<LocalStorageService>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return LocalStorageService(prefs);
});
