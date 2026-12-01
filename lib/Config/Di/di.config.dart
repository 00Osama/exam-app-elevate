// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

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
import '../../features/forget_password/domain/use_cases/reset_password_use_case.dart'
    as _i56;
import '../../features/forget_password/domain/use_cases/send_email_use_case.dart'
    as _i989;
import '../../features/forget_password/domain/use_cases/verify_otp_use_case.dart'
    as _i222;
import '../../features/forget_password/presentation/view_model/forget_password_view_model.dart'
    as _i416;
import '../dio/dio_module.dart' as _i977;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    gh.singleton<_i361.Dio>(() => dioModule.dio);
    gh.lazySingleton<_i639.ForgetPasswordRepo>(
      () => _i216.ForgetPasswordRepoImpl(
        gh<_i223.ForgetPasswordRemoteDataSourceImpl>(instanceName: 'test'),
      ),
    );
    gh.lazySingleton<_i612.ForgetPasswordRemoteDataSource>(
      () => _i584.ForgetPasswordRemoteDataSourceImpl(),
      instanceName: 'test',
    );
    gh.lazySingleton<_i56.ResetPasswordUseCase>(
      () => _i56.ResetPasswordUseCase(gh<_i639.ForgetPasswordRepo>()),
    );
    gh.lazySingleton<_i989.SendEmailUseCase>(
      () => _i989.SendEmailUseCase(gh<_i639.ForgetPasswordRepo>()),
    );
    gh.lazySingleton<_i222.VerifyOtpUseCase>(
      () => _i222.VerifyOtpUseCase(gh<_i639.ForgetPasswordRepo>()),
    );
    gh.lazySingleton<_i465.AuthApiClient>(
      () => _i465.AuthApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i416.ForgetPasswordViewModel>(
      () => _i416.ForgetPasswordViewModel(
        gh<_i989.SendEmailUseCase>(),
        gh<_i222.VerifyOtpUseCase>(),
        gh<_i56.ResetPasswordUseCase>(),
      ),
    );
    gh.lazySingleton<_i612.ForgetPasswordRemoteDataSource>(
      () => _i223.ForgetPasswordRemoteDataSourceImpl(gh<_i465.AuthApiClient>()),
      instanceName: 'prod',
    );
    return this;
  }
}

class _$DioModule extends _i977.DioModule {}
