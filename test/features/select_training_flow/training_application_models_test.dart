import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/entities/training_application_enums.dart';

void main() {
  group('training application models', () {
    test('maps enum wire values', () {
      expect(TrainingProgramType.cooperative.value, 'Cooperative');
      expect(
        ProgramDuration.fromValue('ThreeMonths'),
        ProgramDuration.threeMonths,
      );
      expect(
        TrainingDocumentType.recommendationLetter.value,
        'RecommendationLetter',
      );
      expect(GeographicScope.myCity.value, 'MyCity');
      expect(
        PreferenceStatus.fromValue('PendingPayment'),
        PreferenceStatus.pendingPayment,
      );
    });

    test('creates uploaded document metadata from PlatformFile', () {
      final document = UploadedTrainingDocument.fromFile(
        documentType: TrainingDocumentType.cv,
        storageUrl: 'https://storage/cv.pdf',
        file: PlatformFile(
          name: 'cv.pdf',
          size: 128,
          bytes: Uint8List.fromList(<int>[1, 2, 3]),
        ),
      );

      expect(document.documentType, TrainingDocumentType.cv);
      expect(document.fileName, 'cv.pdf');
      expect(document.contentType, 'application/pdf');
      expect(document.fileSizeBytes, 128);
      expect(document.storageUrl, 'https://storage/cv.pdf');
    });

    test('builds submit request json with priority ranks', () {
      final draft = TrainingApplicationDraft(
        programType: TrainingProgramType.cooperative,
        specialization: 'Computer Science',
        geographicScope: GeographicScope.allCities,
        duration: ProgramDuration.oneMonth,
        documents: const <UploadedTrainingDocument>[
          UploadedTrainingDocument(
            documentType: TrainingDocumentType.nationalId,
            storageUrl: 'storage',
            fileName: 'id.pdf',
            contentType: 'application/pdf',
            fileSizeBytes: 10,
          ),
        ],
      );
      final request = SubmitTrainingApplicationRequest(
        draft: draft,
        selectedPrograms: const <SelectedTrainingProgram>[
          SelectedTrainingProgram(programId: 'p1', priorityRank: 1),
          SelectedTrainingProgram(programId: 'p2', priorityRank: 2),
        ],
      );

      final json = request.toJson();

      expect(json['programType'], 'Cooperative');
      expect(json['duration'], 'OneMonth');
      expect(json['geographicScope'], 'AllCities');
      expect((json['selectedPrograms'] as List).last['priorityRank'], 2);
    });

    test('maps dashboard preferences and statuses', () {
      final dashboard = TrainingDashboard.fromJson(<String, dynamic>{
        'applicationId': 'app',
        'preferences': <Map<String, dynamic>>[
          <String, dynamic>{
            'programId': 'p1',
            'programName': 'Program',
            'organizationName': 'Org',
            'status': 'Rejected',
            'recommendationNotes': '',
            'rejectionReason': 'Full',
          },
        ],
      });

      expect(dashboard.applicationId, 'app');
      expect(dashboard.preferences.single.status, PreferenceStatus.rejected);
      expect(dashboard.preferences.single.rejectionReason, 'Full');
    });

    test('maps payment price breakdown response', () {
      final price = PaymentPriceBreakdown.fromJson(<String, dynamic>{
        'programType': 'Cooperative',
        'duration': 'OneMonth',
        'currency': 'SAR',
        'originalPrice': 1200,
        'discount': '150.5',
        'finalPrice': 1049.5,
      });

      expect(price.programType, 'Cooperative');
      expect(price.duration, 'OneMonth');
      expect(price.currency, 'SAR');
      expect(price.originalPrice, 1200);
      expect(price.discount, 150.5);
      expect(price.finalPrice, 1049.5);
    });

    test('maps payment initialization response', () {
      final result = PaymentInitializationResult.fromJson(<String, dynamic>{
        'invoiceNumber': 'INV-12345',
        'checkoutUrl': 'https://checkout.tap.company',
      });

      expect(result.invoiceNumber, 'INV-12345');
      expect(result.checkoutUrl, 'https://checkout.tap.company');
    });

    test('maps captured and failed payment verification responses', () {
      final captured = PaymentVerificationResult.fromJson(<String, dynamic>{
        'tapChargeId': 'chg_TS07A542023',
        'status': 'CAPTURED',
        'amount': 1200,
        'currency': 'SAR',
        'invoiceNumber': 'INV-12345',
        'isCaptured': true,
      });
      final failed = PaymentVerificationResult.fromJson(<String, dynamic>{
        'tapChargeId': 'chg_failed',
        'status': 'FAILED',
        'amount': '1200.00',
        'currency': 'SAR',
        'invoiceNumber': 'INV-12346',
        'isCaptured': false,
      });

      expect(captured.isCaptured, isTrue);
      expect(captured.amount, 1200);
      expect(failed.isCaptured, isFalse);
      expect(failed.amount, 1200);
    });
  });
}
