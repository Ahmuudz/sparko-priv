import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'alerts_api_service.g.dart';

@RestApi()
abstract class AlertsApiService {
  factory AlertsApiService(Dio dio, {String? baseUrl}) = _AlertsApiService;

  @GET('/api/notifications')
  Future<HttpResponse<dynamic>> getNotifications({
    @Query('isUnread') bool? isUnread,
  });

  @PATCH('/api/notifications/{id}/read')
  Future<HttpResponse<dynamic>> markAsRead(
    @Path('id') String id,
  );

  @POST('/api/notifications/read-all')
  Future<HttpResponse<dynamic>> markAllAsRead();
}
