import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/profile/domain/entity/profile_entity.dart';
import 'package:exam_app_elevate/features/profile/domain/repos/profile_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProfileDataUseCase {
  GetProfileDataUseCase(this.getProfileDataRepo);
  final ProfileRepo getProfileDataRepo;

  Future<BaseResponse<ProfileEntity>> getProfileData() async {
    return await getProfileDataRepo.getProfileData();
  }
}
