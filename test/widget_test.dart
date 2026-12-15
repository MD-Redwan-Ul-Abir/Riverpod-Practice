import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod_practice/features/notices/data/models/notice_model.dart';
import 'package:riverpod_practice/features/notices/domain/entities/notice_entity.dart';

void main() {
  test('NoticeModel maps category and localized fields to entity', () {
    final model = NoticeModel.fromJson({
      'id': 'n_001',
      'category': 'classes',
      'title_en': 'Class rescheduled',
      'title_bn': 'ক্লাসের সময় পরিবর্তন',
      'body_en': "Tomorrow's Math class moves from 4 PM to 5 PM.",
      'body_bn': 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
      'published_at': '2026-12-15T09:45:00.000Z',
      'is_read': false,
    });

    final entity = model.toEntity();

    expect(entity.category, NoticeCategory.classes);
    expect(entity.titleEn, 'Class rescheduled');
    expect(entity.isRead, isFalse);
    expect(entity.copyWith(isRead: true).isRead, isTrue);
  });
}
