import 'package:dio/dio.dart';
import 'package:exam_app_elevate/Config/Constants/app_end_points.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_new_token_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_request_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';
import 'package:exam_app_elevate/features/profile/data/models/user.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'api_client.g.dart';

@RestApi()
@lazySingleton
abstract class ProfileApiClient {
  @factoryMethod
  factory ProfileApiClient(Dio dio) = _ProfileApiClient;

  @GET(AppEndPoints.profileData)
  Future<ProfileData> getProfileData();

  @PUT(AppEndPoints.editProfile)
  Future<ProfileData> updateProfile(@Body() User profileData);

  @GET(AppEndPoints.logout)
  Future<void> logout();

  @PATCH(AppEndPoints.changePassword)
  Future<ChangePasswordNewTokenResponse> changePassword(
    @Body() ChangePasswordRequestModel changePassword,
  );
}
