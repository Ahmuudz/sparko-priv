import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:sparko/features/auth/data/models/auth_request_models.dart';
import 'package:sparko/features/auth/domain/entities/trainee_registration_params.dart';

part 'auth_api_service.g.dart';

@RestApi()
abstract class AuthApiService {
  factory AuthApiService(Dio dio, {String? baseUrl}) = _AuthApiService;

  @POST('/api/auth/login')
  Future<HttpResponse<dynamic>> login(@Body() LoginRequest body);

  @POST('/api/user/register')
  Future<HttpResponse<dynamic>> register(
    @Body() TraineeRegistrationParams body,
  );

  @POST('/api/auth/send-otp')
  Future<HttpResponse<dynamic>> sendOtp(@Body() IdentifierRequest body);

  @POST('/api/auth/otp/verify')
  Future<HttpResponse<dynamic>> verifyOtp(@Body() OtpVerificationRequest body);

  @POST('/api/auth/refresh-token')
  Future<HttpResponse<dynamic>> refreshToken(@Body() RefreshTokenRequest body);

  @POST('/api/auth/forget-password')
  Future<HttpResponse<dynamic>> forgetPassword(@Body() IdentifierRequest body);

  @POST('/api/auth/reset-password')
  Future<HttpResponse<dynamic>> resetPassword(
    @Body() ResetPasswordRequest body,
  );

  @POST('/api/auth/logout')
  Future<HttpResponse<dynamic>> logout(@Body() Map<String, dynamic> body);

  @GET('/api/Profile/user/me')
  Future<HttpResponse<dynamic>> getCurrentProfile();
}
