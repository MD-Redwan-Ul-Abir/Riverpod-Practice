import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice_entity.dart';
import '../../domain/repositories/notice_repository.dart';

part 'notices_provider.g.dart';

final noticeRepositoryProvider = Provider<NoticeRepository>((ref) {
  throw UnimplementedError(
    'noticeRepositoryProvider must be overridden in ProviderScope',
  );
});

@riverpod
class NoticeFilterController extends _$NoticeFilterController {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void setFilter(NoticeFilter filter) => state = filter;
}

@riverpod
class NoticesNotifier extends _$NoticesNotifier {
  final Set<String> _inFlightReadIds = {};
  final Set<String> _expandedIds = {};
  final Set<String> _inFlightDeleteIds = {};
  bool _markAllInFlight = false;

  /// IDs of notices currently expanded in place.
  Set<String> get expandedIds => _expandedIds;

  /// Whether a "mark all read" save is currently in flight.
  bool get markAllInFlight => _markAllInFlight;

  /// Whether a read save for [noticeId] is currently in flight.
  bool isReadInFlight(String noticeId) => _inFlightReadIds.contains(noticeId);

  /// Whether a delete save for [noticeId] is currently in flight.
  bool isDeleteInFlight(String noticeId) => _inFlightDeleteIds.contains(noticeId);

  void toggleExpanded(String id) {
    if (_expandedIds.contains(id)) {
      _expandedIds.remove(id);
    } else {
      _expandedIds.add(id);
    }
    final current = state.value;
    if (current != null) {
      state = AsyncData(List<NoticeEntity>.from(current));
    }
  }

  @override
  Future<List<NoticeEntity>> build() async {
    final repository = ref.watch(noticeRepositoryProvider);
    return repository.fetchNotices();
  }

  Future<bool> refresh() async {
    try {
      final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
      state = AsyncData(notices);
      return true;
    } catch (error, stackTrace) {
      if (!state.hasValue) {
        state = AsyncError<List<NoticeEntity>>(error, stackTrace);
      }
      return false;
    }
  }

  Future<bool> markAsRead(String noticeId) async {
    final current = state.value;
    if (current == null) return false;

    final target = current.where((notice) => notice.id == noticeId).firstOrNull;
    if (target == null || target.isRead) return true;
    if (_inFlightReadIds.contains(noticeId)) return true;

    _inFlightReadIds.add(noticeId);
    state = AsyncData([
      for (final notice in current)
        if (notice.id == noticeId) notice.copyWith(isRead: true) else notice,
    ]);

    try {
      await ref.read(noticeRepositoryProvider).markAsRead(noticeId);
      return true;
    } catch (_) {
      state = AsyncData(current);
      return false;
    } finally {
      _inFlightReadIds.remove(noticeId);
    }
  }

  Future<bool> markAllAsRead() async {
    final current = state.value;
    if (current == null || _markAllInFlight) return true;

    final unreadIds = [
      for (final notice in current)
        if (!notice.isRead) notice.id,
    ];
    if (unreadIds.isEmpty) return true;

    _markAllInFlight = true;
    state = AsyncData([
      for (final notice in current) notice.copyWith(isRead: true),
    ]);

    try {
      await ref.read(noticeRepositoryProvider).markAllAsRead(unreadIds);
      return true;
    } catch (_) {
      state = AsyncData(current);
      return false;
    } finally {
      _markAllInFlight = false;
    }
  }

  Future<bool> deleteNotice(String noticeId) async {
    final current = state.value;
    if (current == null) return false;
    if (_inFlightDeleteIds.contains(noticeId)) return true;

    _inFlightDeleteIds.add(noticeId);
    final originalNotices = List<NoticeEntity>.from(current);
    state = AsyncData(current.where((notice) => notice.id != noticeId).toList());

    try {
      await ref.read(noticeRepositoryProvider).deleteNotice(noticeId);
      return true;
    } catch (_) {
      state = AsyncData(originalNotices);
      return false;
    } finally {
      _inFlightDeleteIds.remove(noticeId);
    }
  }
}

@riverpod
AsyncValue<List<NoticeEntity>> filteredNotices(Ref ref) {
  final filter = ref.watch(noticeFilterControllerProvider);
  final noticesAsync = ref.watch(noticesProvider);

  return noticesAsync.whenData((notices) {
    return switch (filter) {
      NoticeFilter.all => notices,
      NoticeFilter.unread => notices.where((n) => !n.isRead).toList(),
      NoticeFilter.classes =>
        notices.where((n) => n.category == NoticeCategory.classes).toList(),
      NoticeFilter.exams =>
        notices.where((n) => n.category == NoticeCategory.exams).toList(),
      NoticeFilter.general =>
        notices.where((n) => n.category == NoticeCategory.general).toList(),
    };
  });
}
