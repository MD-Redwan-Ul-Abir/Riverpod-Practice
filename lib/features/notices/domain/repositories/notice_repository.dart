import '../entities/notice_entity.dart';

abstract class NoticeRepository {
  Future<List<NoticeEntity>> fetchNotices();
  Future<void> markAsRead(String noticeId);
  Future<void> markAllAsRead(List<String> unreadIds);
  Future<void> deleteNotice(String noticeId);
}
