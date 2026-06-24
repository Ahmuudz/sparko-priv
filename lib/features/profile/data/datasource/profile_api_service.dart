import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'profile_api_service.g.dart';

@RestApi()
abstract class ProfileApiService {
  factory ProfileApiService(Dio dio, {String? baseUrl}) = _ProfileApiService;

  @GET('/api/Profile/user/me')
  Future<HttpResponse<dynamic>> getCurrentProfile();

  @PUT('/api/user-profile/language')
  Future<HttpResponse<dynamic>> updateLanguage(
    @Body() Map<String, dynamic> body,
  );

  @MultiPart()
  @PUT('/api/user-profile/avatar')
  Future<HttpResponse<dynamic>> uploadAvatar(
    @Part(name: 'File') MultipartFile file,
  );

  @PUT('/api/user-profile/details')
  Future<HttpResponse<dynamic>> updateDetails(
    @Body() Map<String, dynamic> body,
  );

  @PUT('/api/user-profile/notifications')
  Future<HttpResponse<dynamic>> updateNotifications(
    @Body() Map<String, dynamic> body,
  );

  @PUT('/api/user-profile/privacy')
  Future<HttpResponse<dynamic>> updatePrivacy(
    @Body() Map<String, dynamic> body,
  );
}
