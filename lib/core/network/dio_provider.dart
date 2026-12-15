import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'mock_notices_data.dart';

enum DebugMode { none, failLoad, failSave, emptyList }

class DebugModeNotifier extends Notifier<DebugMode> {
  @override
  DebugMode build() => DebugMode.none;

  void setMode(DebugMode mode) => state = mode;

  void cycle() {
    state = DebugMode.values[(state.index + 1) % DebugMode.values.length];
  }
}

final debugModeProvider = NotifierProvider<DebugModeNotifier, DebugMode>(
  DebugModeNotifier.new,
);

class _MockNoticesInterceptor extends Interceptor {
  _MockNoticesInterceptor(this.ref);

  final Ref ref;

  static const Duration _mockDelay = Duration(seconds: 5);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    await Future<void>.delayed(_mockDelay);

    final mode = ref.read(debugModeProvider);
    final path = options.path;

    if (path == '/notices' && options.method == 'GET') {
      if (mode == DebugMode.failLoad) {
        ref.read(debugModeProvider.notifier).setMode(DebugMode.none);
        handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.badResponse,
            response: Response<dynamic>(
              requestOptions: options,
              statusCode: 503,
              statusMessage: 'Simulated load failure',
            ),
            message: 'Simulated load failure',
          ),
        );
        return;
      }

      if (mode == DebugMode.emptyList) {
        handler.resolve(
          Response<dynamic>(
            requestOptions: options,
            statusCode: 200,
            data: {
              'server_time': DateTime.now().toUtc().toIso8601String(),
              'notices': <dynamic>[],
            },
          ),
        );
        return;
      }

      final rawNotices = await MockNoticesData.loadNoticesJson();
      var notices = rawNotices.map((notice) {
        final copy = Map<String, dynamic>.from(notice);
        copy['is_read'] = MockNoticesData.inMemoryReadIds.contains(copy['id']);
        return copy;
      }).toList();

      if (options.queryParameters['filter'] == 'unread') {
        notices = notices
            .where((notice) => notice['is_read'] == false)
            .toList();
      }

      handler.resolve(
        Response<dynamic>(
          requestOptions: options,
          statusCode: 200,
          data: {
            'server_time': DateTime.now().toUtc().toIso8601String(),
            'notices': notices,
          },
        ),
      );
      return;
    }

    if (path == '/notices/read-all' && options.method == 'POST') {
      if (mode == DebugMode.failSave) {
        ref.read(debugModeProvider.notifier).setMode(DebugMode.none);
        handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.badResponse,
            response: Response<dynamic>(
              requestOptions: options,
              statusCode: 503,
              statusMessage: 'Simulated save failure',
            ),
            message: 'Simulated save failure',
          ),
        );
        return;
      }

      final rawNotices = await MockNoticesData.loadNoticesJson();
      final allIds = rawNotices
          .map((notice) => notice['id'] as String)
          .toList();
      final updated = allIds
          .where((id) => !MockNoticesData.inMemoryReadIds.contains(id))
          .length;
      MockNoticesData.inMemoryReadIds.addAll(allIds);
      handler.resolve(
        Response<dynamic>(
          requestOptions: options,
          statusCode: 200,
          data: {'updated': updated},
        ),
      );
      return;
    }

    final readMatch = RegExp(r'^/notices/([^/]+)/read$').firstMatch(path);
    if (readMatch != null && options.method == 'POST') {
      if (mode == DebugMode.failSave) {
        ref.read(debugModeProvider.notifier).setMode(DebugMode.none);
        handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.badResponse,
            response: Response<dynamic>(
              requestOptions: options,
              statusCode: 503,
              statusMessage: 'Simulated save failure',
            ),
            message: 'Simulated save failure',
          ),
        );
        return;
      }

      final id = readMatch.group(1)!;
      MockNoticesData.inMemoryReadIds.add(id);
      handler.resolve(
        Response<dynamic>(
          requestOptions: options,
          statusCode: 200,
          data: {'id': id, 'is_read': true},
        ),
      );
      return;
    }

    handler.next(options);
  }
}

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://mock.local/api',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
  dio.interceptors.add(_MockNoticesInterceptor(ref));
  return dio;
});
