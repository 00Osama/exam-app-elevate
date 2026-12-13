import 'package:dio/dio.dart';
import 'package:exam_app_elevate/Config/Constants/app_end_points.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';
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
  Future<ProfileData> getProfileData(@Header('token') String token);

  @PUT(AppEndPoints.editProfile)
  Future<ProfileData> updateProfile(
    @Header('token') String token,
    @Body() ProfileData profileData,
  );
}
