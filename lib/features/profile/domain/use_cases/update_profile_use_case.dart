import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';
import 'package:exam_app_elevate/features/profile/domain/entity/profile_entity.dart';
import 'package:exam_app_elevate/features/profile/domain/repos/profile_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateProfileUseCase {
  UpdateProfileUseCase(this.getProfileDataRepo);
  final GetProfileDataRepo getProfileDataRepo;

  Future<BaseResponse<ProfileEntity>> updateProfile(
    String token,
    ProfileData newProfileData,
  ) async {
    return await getProfileDataRepo.updateProfile(token, newProfileData);
  }
}
