import 'package:dio/dio.dart';

import '../models/notice_model.dart';

abstract class NoticeRemoteDataSource {
  Future<List<NoticeModel>> fetchNotices();
}

class NoticeRemoteDataSourceImpl implements NoticeRemoteDataSource {
  const NoticeRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<NoticeModel>> fetchNotices() async {
    final response = await _dio.get<List<dynamic>>('/notices');
    final rawList = response.data ?? const <dynamic>[];
    return rawList
        .map((item) => NoticeModel.fromJson(Map<String, dynamic>.from(item as Map)))
        .toList();
  }
}
