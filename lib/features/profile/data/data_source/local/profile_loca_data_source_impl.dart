import 'package:exam_app_elevate/core/constants/app_storage_keys.dart';
import 'package:exam_app_elevate/features/profile/data/data_source/local/profile_loca_data_source.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileLocalDataSource)
class ProfileLocalDataSourceImpl implements ProfileLocalDataSource {
  ProfileLocalDataSourceImpl(this._storage);

  final FlutterSecureStorage _storage;

  @override
  Future<void> updateToken(String token) {
    return _storage.write(key: StorageKeys.token, value: token);
  }

  @override
  Future<void> clearToken() async {
    await _storage.delete(key: StorageKeys.token);
    await _storage.delete(key: StorageKeys.rememberMe);
  }

  @override
  Future<void> clearRememberMe() async {
    await _storage.delete(key: StorageKeys.rememberMe);
  }
}
