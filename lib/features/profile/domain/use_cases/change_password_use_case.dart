import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_new_token_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_request_model.dart';
import 'package:exam_app_elevate/features/profile/domain/repos/profile_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangePasswordUseCase {
  ChangePasswordUseCase(this.getProfileDataRepo);
  final ProfileRepo getProfileDataRepo;

  Future<BaseResponse<ChangePasswordNewTokenResponse>> changePassword(
    ChangePasswordRequestModel changePassword,
  ) async {
    return await getProfileDataRepo.changePassword(changePassword);
  }
}
