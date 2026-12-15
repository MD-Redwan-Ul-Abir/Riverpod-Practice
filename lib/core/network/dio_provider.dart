import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'mock_notices_data.dart';

/// Debug switch to simulate network failures in the mock Dio interceptor.
class DebugFailureSwitchNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() => state = !state;
  void setEnabled(bool enabled) => state = enabled;
}

final debugFailureSwitchProvider =
    NotifierProvider<DebugFailureSwitchNotifier, bool>(
      DebugFailureSwitchNotifier.new,
    );

/// Intercepts `/notices` requests and serves mock JSON with optional failure.
class _MockNoticesInterceptor extends Interceptor {
  _MockNoticesInterceptor(this.ref);

  final Ref ref;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));

    if (ref.read(debugFailureSwitchProvider)) {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.badResponse,
          response: Response<dynamic>(
            requestOptions: options,
            statusCode: 503,
            statusMessage: 'Simulated network failure',
          ),
          message: 'Simulated network failure',
        ),
      );
      return;
    }

    if (options.path == '/notices' && options.method == 'GET') {
      handler.resolve(
        Response<dynamic>(
          requestOptions: options,
          statusCode: 200,
          data: MockNoticesData.starterNoticesJson,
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
