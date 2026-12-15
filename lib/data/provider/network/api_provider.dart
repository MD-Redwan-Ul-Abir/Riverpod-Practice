import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../../app/config/global_vars.dart';
import 'api_endpoints.dart';
import 'app_exceptions.dart';

/// A thin wrapper around [Dio] that injects the bearer token, applies sensible
/// timeouts, and maps responses to data or typed [AppException]s.
class APIProvider {
  static const Duration _timeout = Duration(seconds: 30);

  final Dio _client = Dio(BaseOptions(
    connectTimeout: _timeout,
    receiveTimeout: _timeout,
    receiveDataWhenStatusError: true,
    followRedirects: true,
    maxRedirects: 3,
  ));

  APIProvider() {
    if (kDebugMode) {
      _client.interceptors.add(
        LogInterceptor(responseBody: true, requestBody: true),
      );
    }
  }

  Map<String, String> _headers({bool auth = true}) {
    final headers = <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    };
    if (auth && Globals.authToken.isNotEmpty) {
      headers['Authorization'] = 'Bearer ${Globals.authToken}';
    }
    return headers;
  }

  String _resolve(String endpoint, String? fullUrl) =>
      fullUrl ?? (ApiEndPoints.baseUrl + endpoint);

  Future<dynamic> get(
    String endpoint, {
    Map<String, dynamic>? query,
    bool auth = true,
    String? fullUrl,
  }) {
    return _send(() => _client.get(
          _resolve(endpoint, fullUrl),
          queryParameters: query,
          options: Options(headers: _headers(auth: auth)),
        ));
  }

  Future<dynamic> post(
    String endpoint, {
    dynamic body,
    bool auth = true,
    String? fullUrl,
  }) {
    return _send(() => _client.post(
          _resolve(endpoint, fullUrl),
          data: body,
          options: Options(headers: _headers(auth: auth)),
        ));
  }

  Future<dynamic> put(
    String endpoint, {
    dynamic body,
    bool auth = true,
    String? fullUrl,
  }) {
    return _send(() => _client.put(
          _resolve(endpoint, fullUrl),
          data: body,
          options: Options(headers: _headers(auth: auth)),
        ));
  }

  Future<dynamic> patch(
    String endpoint, {
    dynamic body,
    bool auth = true,
    String? fullUrl,
  }) {
    return _send(() => _client.patch(
          _resolve(endpoint, fullUrl),
          data: body,
          options: Options(headers: _headers(auth: auth)),
        ));
  }

  Future<dynamic> delete(
    String endpoint, {
    dynamic body,
    bool auth = true,
    String? fullUrl,
  }) {
    return _send(() => _client.delete(
          _resolve(endpoint, fullUrl),
          data: body,
          options: Options(headers: _headers(auth: auth)),
        ));
  }

  Future<dynamic> multipart(
    String endpoint, {
    required FormData formData,
    bool auth = true,
    String? fullUrl,
  }) {
    return _send(() => _client.post(
          _resolve(endpoint, fullUrl),
          data: formData,
          options: Options(headers: _headers(auth: auth)),
        ));
  }

  Future<dynamic> _send(Future<Response> Function() request) async {
    try {
      return _returnResponse(await request());
    } on TimeoutException {
      throw TimeOutException('Request timed out');
    } on SocketException {
      throw FetchDataException('No internet connection');
    } on DioException catch (e) {
      if (e.response != null) return _returnResponse(e.response!);
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout) {
        throw TimeOutException('Request timed out');
      }
      throw FetchDataException('No internet connection');
    }
  }

  dynamic _returnResponse(Response response) {
    final code = response.statusCode ?? 0;
    if (code >= 200 && code < 300) {
      return response.data;
    } else if (code == 400) {
      throw BadRequestException(_message(response));
    } else if (code == 401 || code == 403) {
      throw UnauthorisedException(_message(response));
    } else if (code == 404) {
      throw NotFoundException(_message(response));
    } else if (code >= 500) {
      throw ServerException(_message(response));
    }
    throw FetchDataException('Error ($code): ${_message(response)}');
  }

  String _message(Response response) {
    final data = response.data;
    if (data is Map && data['message'] != null) {
      return data['message'].toString();
    }
    if (data is String && data.isNotEmpty) return data;
    return 'Unexpected error';
  }
}
