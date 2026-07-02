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

  @GET('/api/SupportTicket')
  Future<HttpResponse<dynamic>> getSupportTickets();

  @GET('/api/SupportTicket/{id}')
  Future<HttpResponse<dynamic>> getSupportTicketDetails(
    @Path('id') String id,
    @Query('Ticketid') String ticketId,
  );

  @POST('/api/SupportTicket')
  @MultiPart()
  Future<HttpResponse<dynamic>> createSupportTicket({
    @Part(name: 'Type') required String type,
    @Part(name: 'Description') required String description,
    @Part(name: 'Attachment') MultipartFile? attachment,
  });

  @GET('/api/support/livechat/{roomId}/history')
  Future<HttpResponse<dynamic>> getChatHistory(
    @Path('roomId') String roomId,
  );

  @POST('/api/support/livechat/{roomId}/send')
  Future<HttpResponse<dynamic>> sendChatMessage(
    @Path('roomId') String roomId,
    @Body() Map<String, dynamic> body,
  );
}
