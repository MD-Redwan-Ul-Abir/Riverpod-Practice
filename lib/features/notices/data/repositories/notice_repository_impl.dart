import '../../../../core/network/mock_notices_data.dart';
import '../../../../core/storage/local_storage_provider.dart';
import '../../domain/entities/notice_entity.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/notice_remote_datasource.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  const NoticeRepositoryImpl({
    required this.remoteDataSource,
    required this.localStorage,
  });

  final NoticeRemoteDataSource remoteDataSource;
  final LocalStorageService localStorage;

  @override
  Future<List<NoticeEntity>> fetchNotices() async {
    final models = await remoteDataSource.fetchNotices();
    final persistedReadIds = localStorage.getReadNoticeIds();
    final persistedDeletedIds = localStorage.getDeletedNoticeIds();

    return models.map((model) {
      final entity = model.toEntity();
      if (persistedDeletedIds.contains(entity.id)) {
        return null;
      }
      if (persistedReadIds.contains(entity.id)) {
        return entity.copyWith(isRead: true);
      }
      return entity;
    }).whereType<NoticeEntity>().toList();
  }

  @override
  Future<void> markAsRead(String noticeId) async {
    await remoteDataSource.markAsRead(noticeId);
    MockNoticesData.inMemoryReadIds.add(noticeId);
    await localStorage.markNoticeRead(noticeId);
  }

  @override
  Future<void> markAllAsRead(List<String> unreadIds) async {
    await remoteDataSource.markAllAsRead();
    MockNoticesData.inMemoryReadIds.addAll(unreadIds);
    final combined = {...localStorage.getReadNoticeIds(), ...unreadIds};
    await localStorage.saveReadNoticeIds(combined);
  }

  @override
  Future<void> deleteNotice(String noticeId) async {
    await remoteDataSource.deleteNotice(noticeId);
    await localStorage.markNoticeDeleted(noticeId);
  }
}
