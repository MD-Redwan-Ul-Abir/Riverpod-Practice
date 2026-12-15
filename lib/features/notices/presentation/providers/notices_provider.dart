import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_provider.dart';
import '../../../../core/storage/local_storage_provider.dart';
import '../../data/datasources/notice_remote_datasource.dart';
import '../../data/repositories/notice_repository_impl.dart';
import '../../domain/entities/notice_entity.dart';
import '../../domain/repositories/notice_repository.dart';

part 'notices_provider.g.dart';

@riverpod
NoticeRemoteDataSource noticeRemoteDataSource(Ref ref) {
  return NoticeRemoteDataSourceImpl(ref.watch(dioProvider));
}

@riverpod
NoticeRepository noticeRepository(Ref ref) {
  return NoticeRepositoryImpl(
    remoteDataSource: ref.watch(noticeRemoteDataSourceProvider),
    localStorage: ref.watch(localStorageProvider),
  );
}

@riverpod
class NoticeFilterController extends _$NoticeFilterController {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void setFilter(NoticeFilter filter) => state = filter;
}

@riverpod
class NoticesNotifier extends _$NoticesNotifier {
  @override
  Future<List<NoticeEntity>> build() async {
    final repository = ref.watch(noticeRepositoryProvider);
    return repository.fetchNotices();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(noticeRepositoryProvider).fetchNotices(),
    );
  }

  Future<void> toggleRead(NoticeEntity notice) async {
    final nextRead = !notice.isRead;
    await ref
        .read(noticeRepositoryProvider)
        .toggleReadStatus(notice.id, isRead: nextRead);

    final current = state.value;
    if (current == null) return;

    state = AsyncData([
      for (final item in current)
        if (item.id == notice.id) item.copyWith(isRead: nextRead) else item,
    ]);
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
      NoticeFilter.important => notices.where((n) => n.isImportant).toList(),
      NoticeFilter.academic =>
        notices.where((n) => n.category == NoticeCategory.academic).toList(),
      NoticeFilter.general =>
        notices.where((n) => n.category == NoticeCategory.general).toList(),
    };
  });
}
