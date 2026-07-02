import 'package:file_picker/file_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/select_training_flow/data/models/digital_card_models.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/entities/training_application_enums.dart';
import 'package:sparko/features/select_training_flow/domain/repository/training_applications_repository.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/payment_details_cubit.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/payment_details_state.dart';

void main() {
  group('PaymentDetailsCubit', () {
    late _PaymentRepositoryFake repository;
    late PaymentDetailsCubit cubit;

    setUp(() {
      repository = _PaymentRepositoryFake();
      cubit = PaymentDetailsCubit(
        args: const PaymentDetailsArgs(
          applicationId: 'application-1',
          programType: 'Cooperative',
          duration: 'OneMonth',
        ),
        calculatePriceUseCase: CalculatePaymentPriceUseCase(repository),
        initializePaymentUseCase: InitializePaymentUseCase(repository),
        verifyPaymentUseCase: VerifyPaymentUseCase(repository),
      );
    });

    tearDown(() => cubit.close());

    test('loads initial price', () async {
      final emitted = <PaymentDetailsState>[];
      final subscription = cubit.stream.listen(emitted.add);

      await cubit.loadPrice();
      await pumpEventQueue();
      await subscription.cancel();

      expect(emitted.first.status, PaymentDetailsStatus.loadingPrice);
      expect(emitted.last.status, PaymentDetailsStatus.ready);
      expect(emitted.last.finalAmount, 1200);
      expect(repository.lastCouponCode, isEmpty);
    });

    test('keeps existing price when applying coupon fails', () async {
      await cubit.loadPrice();
      repository.calculateError = const ServerException('كود الخصم غير صحيح');
      cubit.changeCouponCode('BAD');
      final emitted = <PaymentDetailsState>[];
      final subscription = cubit.stream.listen(emitted.add);

      await cubit.applyCoupon();
      await pumpEventQueue();
      await subscription.cancel();

      expect(emitted.last.status, PaymentDetailsStatus.ready);
      expect(emitted.last.finalAmount, 1200);
      expect(emitted.last.message, 'كود الخصم غير صحيح');
      expect(repository.lastCouponCode, 'BAD');
    });

    test('initialize emits checkout ready state', () async {
      final emitted = <PaymentDetailsState>[];
      final subscription = cubit.stream.listen(emitted.add);

      await cubit.startPayment();
      await pumpEventQueue();
      await subscription.cancel();

      expect(emitted.first.status, PaymentDetailsStatus.initializing);
      expect(emitted.last.status, PaymentDetailsStatus.checkoutReady);
      expect(emitted.last.checkoutUrl, 'https://checkout.tap.company');
      expect(emitted.last.invoiceNumber, 'INV-12345');
      expect(repository.lastApplicationId, 'application-1');
    });

    test('verify captured payment emits paid state', () async {
      final emitted = <PaymentDetailsState>[];
      final subscription = cubit.stream.listen(emitted.add);

      await cubit.verifyPayment('chg_success');
      await pumpEventQueue();
      await subscription.cancel();

      expect(emitted.first.status, PaymentDetailsStatus.verifying);
      expect(emitted.last.status, PaymentDetailsStatus.paid);
      expect(emitted.last.verificationResult?.isCaptured, isTrue);
      expect(repository.lastChargeId, 'chg_success');
    });

    test('verify not captured payment emits failure state', () async {
      repository.verifyResult = const PaymentVerificationResult(
        tapChargeId: 'chg_failed',
        status: 'FAILED',
        amount: 1200,
        currency: 'SAR',
        invoiceNumber: 'INV-12346',
        isCaptured: false,
      );
      final emitted = <PaymentDetailsState>[];
      final subscription = cubit.stream.listen(emitted.add);

      await cubit.verifyPayment('chg_failed');
      await pumpEventQueue();
      await subscription.cancel();

      expect(emitted.last.status, PaymentDetailsStatus.paymentFailed);
      expect(emitted.last.verificationResult?.isCaptured, isFalse);
      expect(emitted.last.message, 'فشلت عملية الدفع أو تم إلغاؤها.');
    });
  });
}

class _PaymentRepositoryFake implements TrainingApplicationsRepository {
  PaymentPriceBreakdown priceResult = const PaymentPriceBreakdown(
    programType: 'Cooperative',
    duration: 'OneMonth',
    currency: 'SAR',
    originalPrice: 1200,
    discount: 0,
    finalPrice: 1200,
  );
  PaymentInitializationResult initializeResult =
      const PaymentInitializationResult(
        invoiceNumber: 'INV-12345',
        checkoutUrl: 'https://checkout.tap.company',
      );
  PaymentVerificationResult verifyResult = const PaymentVerificationResult(
    tapChargeId: 'chg_success',
    status: 'CAPTURED',
    amount: 1200,
    currency: 'SAR',
    invoiceNumber: 'INV-12345',
    isCaptured: true,
  );

  Object? calculateError;
  String? lastCouponCode;
  String? lastApplicationId;
  String? lastChargeId;

  @override
  Future<PaymentPriceBreakdown> calculatePrice({
    required String programType,
    required String duration,
    String? couponCode,
  }) async {
    lastCouponCode = couponCode;
    final error = calculateError;
    if (error != null) {
      throw error;
    }
    return priceResult;
  }

  @override
  Future<PaymentInitializationResult> initializePayment({
    required String applicationId,
    required String couponCode,
  }) async {
    lastApplicationId = applicationId;
    lastCouponCode = couponCode;
    return initializeResult;
  }

  @override
  Future<PaymentVerificationResult> verifyPayment(String chargeId) async {
    lastChargeId = chargeId;
    return verifyResult;
  }

  @override
  Future<void> cancelAcceptance(String applicationId) {
    throw UnimplementedError();
  }

  @override
  Future<TrainingAcceptanceDetails> getAcceptanceDetails(String applicationId) {
    throw UnimplementedError();
  }

  @override
  Future<AvailableProgramsPage> getAvailablePrograms({
    required TrainingProgramType programType,
    required String specialization,
    required ProgramDuration duration,
    String? search,
    int page = 1,
    int pageSize = 20,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<TrainingDashboard> getDashboard() {
    throw UnimplementedError();
  }

  @override
  Future<void> submit(SubmitTrainingApplicationRequest request) {
    throw UnimplementedError();
  }

  @override
  Future<UploadedTrainingDocument> uploadDocument({
    required TrainingDocumentType documentType,
    required PlatformFile file,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<DurationValidationResult> validateDuration({
    required TrainingProgramType programType,
    required String specialization,
    required ProgramDuration requestedDuration,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<DigitalCard> getDigitalCard() {
    throw UnimplementedError();
  }

  @override
  Future<String> uploadDigitalCardPhoto(PlatformFile photo) {
    throw UnimplementedError();
  }

  @override
  Future<DigitalCardVerification> verifyDigitalCard(String spkId) {
    throw UnimplementedError();
  }
}
