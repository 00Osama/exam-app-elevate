import 'package:dio/dio.dart';
import 'package:exam_app_elevate/core/constants/app_api_constant.dart';
import 'package:exam_app_elevate/core/constants/app_storage_keys.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

// Adds the saved token to the header of every request
@lazySingleton
class AuthInterceptor extends Interceptor {
  final FlutterSecureStorage _storage;

  AuthInterceptor(this._storage);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final String? token = await _storage.read(key: StorageKeys.token);

    if (token != null) {
      options.headers[ApiConstant.tokenHeader] = token;
    }

    // Continue sending the request
    handler.next(options);
  }
}
