import 'package:dio/dio.dart';

import '../models/notice_model.dart';

abstract class NoticeRemoteDataSource {
  Future<List<NoticeModel>> fetchNotices({bool unreadOnly = false});
  Future<void> markAsRead(String id);
  Future<void> markAllAsRead();
  Future<void> deleteNotice(String id);
}

class NoticeRemoteDataSourceImpl implements NoticeRemoteDataSource {
  const NoticeRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<NoticeModel>> fetchNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );
    final rawList =
        (response.data?['notices'] as List<dynamic>?) ?? const <dynamic>[];
    return rawList
        .map(
          (item) =>
              NoticeModel.fromJson(Map<String, dynamic>.from(item as Map)),
        )
        .toList();
  }

  @override
  Future<void> markAsRead(String id) async {
    await _dio.post<dynamic>('/notices/$id/read');
  }

  @override
  Future<void> markAllAsRead() async {
    await _dio.post<dynamic>('/notices/read-all');
  }

  @override
  Future<void> deleteNotice(String id) async {
    await _dio.delete<dynamic>('/notices/$id');
  }
}
