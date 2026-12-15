enum NoticeCategory { academic, general, important }

enum NoticeFilter { all, unread, important, academic, general }

class NoticeEntity {
  const NoticeEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.isImportant,
    required this.publishedAt,
    required this.isRead,
  });

  final String id;
  final String title;
  final String body;
  final NoticeCategory category;
  final bool isImportant;
  final DateTime publishedAt;
  final bool isRead;

  NoticeEntity copyWith({
    String? id,
    String? title,
    String? body,
    NoticeCategory? category,
    bool? isImportant,
    DateTime? publishedAt,
    bool? isRead,
  }) {
    return NoticeEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      category: category ?? this.category,
      isImportant: isImportant ?? this.isImportant,
      publishedAt: publishedAt ?? this.publishedAt,
      isRead: isRead ?? this.isRead,
    );
  }
}
