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

  @GET('/api/tasks/{taskId}/details')
  Future<HttpResponse<dynamic>> getTaskDetails(@Path('taskId') String taskId);

  @POST('/api/tasks/{taskId}/submit')
  @MultiPart()
  Future<HttpResponse<dynamic>> submitTask({
    @Path('taskId') required String taskId,
    @Part(name: 'Notes') required String notes,
    @Part(name: 'Files') required List<MultipartFile> files,
  });

  @GET('/api/user-dashboard/programs/progress')
  Future<HttpResponse<dynamic>> getProgramsProgress();
}
