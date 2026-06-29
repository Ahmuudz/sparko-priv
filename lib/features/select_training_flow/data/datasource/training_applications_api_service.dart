import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';

part 'training_applications_api_service.g.dart';

@RestApi()
abstract class TrainingApplicationsApiService {
  factory TrainingApplicationsApiService(Dio dio, {String? baseUrl}) =
      _TrainingApplicationsApiService;

  @POST('/api/training-applications/upload-document')
  @MultiPart()
  Future<HttpResponse<dynamic>> uploadDocument({
    @Part(name: 'File') required MultipartFile file,
    @Part(name: 'DocumentType') required String documentType,
  });

  @POST('/api/training-applications/validate-duration')
  Future<HttpResponse<dynamic>> validateDuration(
    @Body() Map<String, dynamic> body,
  );

  @POST('/api/Pricing/calculate')
  Future<HttpResponse<dynamic>> calculatePrice(
    @Body() PaymentPriceRequest body,
  );

  @GET('/api/training-applications/available-programs')
  Future<HttpResponse<dynamic>> getAvailablePrograms({
    @Query('ProgramType') required String programType,
    @Query('Specialization') required String specialization,
    @Query('Duration') required String duration,
    @Query('Search') String? search,
    @Query('Page') int? page,
    @Query('PageSize') int? pageSize,
  });

  @POST('/api/training-applications/submit')
  Future<HttpResponse<dynamic>> submit(
    @Body() SubmitTrainingApplicationRequest body,
  );

  @POST('/api/payments/initiate')
  Future<HttpResponse<dynamic>> initializePayment(
    @Body() InitializePaymentRequest body,
  );

  @GET('/api/payments/{chargeId}/verify')
  Future<HttpResponse<dynamic>> verifyPayment(
    @Path('chargeId') String chargeId,
  );

  @GET('/api/training-applications/dashboard')
  Future<HttpResponse<dynamic>> getDashboard();

  @GET('/api/training-applications/{applicationId}/acceptance-details')
  Future<HttpResponse<dynamic>> getAcceptanceDetails(
    @Path('applicationId') String applicationId,
  );

  @POST('/api/training-applications/{applicationId}/cancel-acceptance')
  Future<HttpResponse<dynamic>> cancelAcceptance(
    @Path('applicationId') String applicationId,
  );

  @GET('/api/digital-cards/me')
  Future<HttpResponse<dynamic>> getDigitalCard();

  @POST('/api/digital-cards/me/photo')
  @MultiPart()
  Future<HttpResponse<dynamic>> uploadDigitalCardPhoto({
    @Part(name: 'photo') required MultipartFile photo,
  });

  @GET('/api/digital-cards/{spkId}/verify')
  Future<HttpResponse<dynamic>> verifyDigitalCard(
    @Path('spkId') String spkId,
  );
}
