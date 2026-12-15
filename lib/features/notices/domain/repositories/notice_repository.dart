import '../entities/notice_entity.dart';

abstract class NoticeRepository {
  Future<List<NoticeEntity>> fetchNotices();
  Future<void> toggleReadStatus(String noticeId, {required bool isRead});
}
