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
  });
}
