import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'tasks_api_service.g.dart';

@RestApi()
abstract class TasksApiService {
  factory TasksApiService(Dio dio, {String? baseUrl}) = _TasksApiService;

  @GET('/api/tasks/programs/{programId}/history-days')
  Future<HttpResponse<dynamic>> getHistoryDays(
    @Path('programId') String programId,
  );

  @GET('/api/tasks/programs/{programId}/timeline')
  Future<HttpResponse<dynamic>> getTimeline(
    @Path('programId') String programId,
    @Query('targetDate') String targetDate,
  );
}
