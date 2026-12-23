abstract interface class ProfileLocalDataSource {
  Future<void> updateToken(String token);
  Future<void> clearToken();
  Future<void> clearRememberMe();
}
