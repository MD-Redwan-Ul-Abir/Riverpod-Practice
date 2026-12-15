import '../../../../core/network/mock_notices_data.dart';
import '../../../../core/storage/local_storage_provider.dart';
import '../../domain/entities/notice_entity.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/notice_remote_datasource.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  const NoticeRepositoryImpl({
    required NoticeRemoteDataSource remoteDataSource,
    required LocalStorageService localStorage,
  }) : _remoteDataSource = remoteDataSource,
       _localStorage = localStorage;

  final NoticeRemoteDataSource _remoteDataSource;
  final LocalStorageService _localStorage;

  @override
  Future<List<NoticeEntity>> fetchNotices() async {
    final models = await _remoteDataSource.fetchNotices();
    final persistedReadIds = _localStorage.getReadNoticeIds();
    final combinedReadIds = {
      ...MockNoticesData.inMemoryReadIds,
      ...persistedReadIds,
    };

    return models
        .map((model) => model.toEntity(isRead: combinedReadIds.contains(model.id)))
        .toList();
  }

  @override
  Future<void> toggleReadStatus(String noticeId, {required bool isRead}) async {
    if (isRead) {
      MockNoticesData.inMemoryReadIds.add(noticeId);
      await _localStorage.markNoticeRead(noticeId);
    } else {
      MockNoticesData.inMemoryReadIds.remove(noticeId);
      await _localStorage.markNoticeUnread(noticeId);
    }
  }
}
