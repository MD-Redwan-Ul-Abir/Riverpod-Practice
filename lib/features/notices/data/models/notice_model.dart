import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice_entity.dart';

part 'notice_model.freezed.dart';
part 'notice_model.g.dart';

@freezed
abstract class NoticeModel with _$NoticeModel {
  const NoticeModel._();

  const factory NoticeModel({
    required String id,
    required String title,
    required String body,
    required String category,
    @Default(false) bool isImportant,
    required DateTime publishedAt,
  }) = _NoticeModel;

  factory NoticeModel.fromJson(Map<String, dynamic> json) =>
      _$NoticeModelFromJson(json);

  NoticeEntity toEntity({required bool isRead}) {
    final parsedCategory = switch (category.toLowerCase()) {
      'academic' => NoticeCategory.academic,
      'important' => NoticeCategory.important,
      _ => NoticeCategory.general,
    };

    return NoticeEntity(
      id: id,
      title: title,
      body: body,
      category: parsedCategory,
      isImportant: isImportant,
      publishedAt: publishedAt,
      isRead: isRead,
    );
  }
}
