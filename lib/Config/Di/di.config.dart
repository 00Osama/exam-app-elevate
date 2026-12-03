// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/auth/login/data/api_client/auth_api_client.dart'
    as _i243;
import '../../features/auth/login/data/data_sources/local/sign_in_local_data_source.dart'
    as _i277;
import '../../features/auth/login/data/data_sources/local/sign_in_local_data_source_impl.dart'
    as _i45;
import '../../features/auth/login/data/data_sources/remote/sign_in_remote_data_source.dart'
    as _i231;
import '../../features/auth/login/data/data_sources/remote/sign_in_remote_data_source_impl.dart'
    as _i613;
import '../../features/auth/login/data/repository/sign_in_reposatorie_impl.dart'
    as _i769;
import '../../features/auth/login/domain/repository/sign_in_reposatorie.dart'
    as _i965;
import '../../features/auth/login/domain/use_cases/is_logged_in_use_case.dart'
    as _i693;
import '../../features/auth/login/domain/use_cases/sign_in_use_case.dart'
    as _i840;
import '../../features/auth/login/presentation/view_model/sign_in_cubit.dart'
    as _i497;
import '../../features/auth/sign_up/data/data_source/remote/sign_up_remote_data_source.dart'
    as _i595;
import '../../features/auth/sign_up/data/data_source/remote/sign_up_remote_data_source_impl.dart'
    as _i118;
import '../../features/auth/sign_up/data/repository/sign_up_reposatorie_impl.dart'
    as _i900;
import '../../features/auth/sign_up/data/sign_up_api_client/sign_up_api_client.dart'
    as _i123;
import '../../features/auth/sign_up/domain/repository/sign_up_repository.dart'
    as _i988;
import '../../features/auth/sign_up/domain/use_cases/sign_up_use_case.dart'
    as _i46;
import '../../features/auth/sign_up/presentation/view_model/sign_up_cubit.dart'
    as _i649;
import '../../features/exam/data/api_client/exam_api_client.dart' as _i894;
import '../../features/exam/data/data_sources/local/exam_local_data_source.dart'
    as _i1034;
import '../../features/exam/data/data_sources/local/exam_local_data_source_impl.dart'
    as _i87;
import '../../features/exam/data/data_sources/remote/exam_remote_data_source.dart'
    as _i4;
import '../../features/exam/data/data_sources/remote/exam_remote_data_source_impl.dart'
    as _i899;
import '../../features/exam/data/repository/exam_repository_impl.dart' as _i533;
import '../../features/exam/domain/repository/exam_repository.dart' as _i828;
import '../../features/forget_password/api/api_client.dart' as _i465;
import '../../features/forget_password/data/data_source/implement/remote/remote_data_source_impl_prod.dart'
    as _i223;
import '../../features/forget_password/data/data_source/implement/remote/remote_data_source_impl_test.dart'
    as _i584;
import '../../features/forget_password/data/data_source/interface/remote/remote_data_source.dart'
    as _i612;
import '../../features/forget_password/data/repos/forget_password_repo_impl.dart'
    as _i216;
import '../../features/forget_password/domain/repos/forget_password_repo.dart'
    as _i639;
import '../../features/forget_password/domain/use_cases/forget_password_use_case.dart'
    as _i437;
import '../../features/forget_password/domain/use_cases/reset_password_use_case.dart'
    as _i56;
import '../../features/forget_password/domain/use_cases/verify_otp_use_case.dart'
    as _i222;
import '../../features/forget_password/presentation/view_model/forget_password_view_model.dart'
    as _i416;
import '../DIo/dio_module.dart' as _i100;
import '../storage/storage_module.dart' as _i699;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    final storageModule = _$StorageModule();
    gh.singleton<_i361.Dio>(() => dioModule.dio);
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => storageModule.secureStorage,
    );
    gh.factory<_i1034.ExamLocalDataSource>(
      () => _i87.ExamLocalDataSourceimpl(),
    );
    gh.factory<_i828.ExamRepository>(() => _i533.ExamRepositoryImpl());
    gh.factory<_i277.SignInLocalDataSource>(
      () => _i45.SignInLocalDataSourceImpl(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i612.ForgetPasswordRemoteDataSource>(
      () => _i584.ForgetPasswordRemoteDataSourceImpl(),
      instanceName: 'test',
    );
    gh.lazySingleton<_i243.AuthApiClient>(
      () => _i243.AuthApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i123.SignUpApiClient>(
      () => _i123.SignUpApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i894.ExamApiClient>(
      () => _i894.ExamApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i465.ForgetPasswordApiClient>(
      () => _i465.ForgetPasswordApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i4.ExamRemoteDataSource>(
      () => _i899.ExamRemoteDataSourceimpl(),
    );
    gh.factory<_i595.SignUpRemoteDataSource>(
      () => _i118.SignUpRemoteDataSourceImpl(gh<_i123.SignUpApiClient>()),
    );
    gh.lazySingleton<_i612.ForgetPasswordRemoteDataSource>(
      () => _i223.ForgetPasswordRemoteDataSourceImpl(
        gh<_i465.ForgetPasswordApiClient>(),
      ),
      instanceName: 'prod',
    );
    gh.factory<_i231.SignInRemoteDataSource>(
      () => _i613.SignInRemoteDataSourceImpl(gh<_i243.AuthApiClient>()),
    );
    gh.lazySingleton<_i639.ForgetPasswordRepo>(
      () => _i216.ForgetPasswordRepoImpl(
        gh<_i612.ForgetPasswordRemoteDataSource>(instanceName: 'test'),
      ),
    );
    gh.factory<_i965.SignInRepository>(
      () => _i769.SignInRepositoryImpl(
        gh<_i231.SignInRemoteDataSource>(),
        gh<_i277.SignInLocalDataSource>(),
      ),
    );
    gh.factory<_i840.SignInUseCase>(
      () => _i840.SignInUseCase(gh<_i965.SignInRepository>()),
    );
    gh.factory<_i988.SignUpRepository>(
      () => _i900.SignUpRepositoryImpl(gh<_i595.SignUpRemoteDataSource>()),
    );
    gh.factory<_i693.IsLoggedInUseCase>(
      () => _i693.IsLoggedInUseCase(gh<_i965.SignInRepository>()),
    );
    gh.lazySingleton<_i437.ForgetPasswordUseCase>(
      () => _i437.ForgetPasswordUseCase(gh<_i639.ForgetPasswordRepo>()),
    );
    gh.lazySingleton<_i56.ResetPasswordUseCase>(
      () => _i56.ResetPasswordUseCase(gh<_i639.ForgetPasswordRepo>()),
    );
    gh.lazySingleton<_i222.VerifyOtpUseCase>(
      () => _i222.VerifyOtpUseCase(gh<_i639.ForgetPasswordRepo>()),
    );
    gh.factory<_i497.SignInViewModel>(
      () => _i497.SignInViewModel(gh<_i840.SignInUseCase>()),
    );
    gh.factory<_i46.SignUpUseCase>(
      () => _i46.SignUpUseCase(gh<_i988.SignUpRepository>()),
    );
    gh.factory<_i416.ForgetPasswordViewModel>(
      () => _i416.ForgetPasswordViewModel(
        gh<_i437.ForgetPasswordUseCase>(),
        gh<_i222.VerifyOtpUseCase>(),
        gh<_i56.ResetPasswordUseCase>(),
      ),
    );
    gh.factory<_i649.SignUpViewModel>(
      () => _i649.SignUpViewModel(gh<_i46.SignUpUseCase>()),
    );
    return this;
  }
}

class _$DioModule extends _i100.DioModule {}

class _$StorageModule extends _i699.StorageModule {}
