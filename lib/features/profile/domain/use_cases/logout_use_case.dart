import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/profile/domain/repos/profile_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class LogoutUseCase {
  LogoutUseCase(this.getProfileDataRepo);
  final ProfileRepo getProfileDataRepo;

  Future<BaseResponse<void>> logout() async {
    return await getProfileDataRepo.logout();
  }
}
