import 'package:flutter_test/flutter_test.dart';
import 'package:sparko/features/home/data/models/home_summary_model.dart';

void main() {
  group('HomeSummaryModel', () {
    test('fromJson parses correct fields and converts dynamic fields safely', () {
      final json = {
        'traineeName': 'Majed Alenazi',
        'photoUrl': '/avatars/majed.jpg',
        'totalTasks': 10.0,
        'inProgressTasks': 3,
        'completedTasks': 7,
        'progressPercentage': 70.0,
        'spkId': 'SPK-123',
        'cardStatus': 'Active',
        'opportunityActionRoute': 'RestrictionModal',
      };

      final model = HomeSummaryModel.fromJson(json);

      expect(model.traineeName, 'Majed Alenazi');
      expect(model.photoUrl, '/avatars/majed.jpg');
      expect(model.totalTasks, 10);
      expect(model.inProgressTasks, 3);
      expect(model.completedTasks, 7);
      expect(model.progressPercentage, 70);
      expect(model.spkId, 'SPK-123');
      expect(model.cardStatus, 'Active');
      expect(model.opportunityActionRoute, 'RestrictionModal');
    });

    test('fromJson handles null values and missing keys gracefully', () {
      final json = <String, dynamic>{};

      final model = HomeSummaryModel.fromJson(json);

      expect(model.traineeName, '');
      expect(model.photoUrl, '');
      expect(model.totalTasks, 0);
      expect(model.inProgressTasks, 0);
      expect(model.completedTasks, 0);
      expect(model.progressPercentage, 0);
      expect(model.spkId, '');
      expect(model.cardStatus, '');
      expect(model.opportunityActionRoute, '');
    });

    test('toJson serializes correctly', () {
      const model = HomeSummaryModel(
        traineeName: 'Ali Ahmed',
        photoUrl: '/url/to/photo',
        totalTasks: 4,
        inProgressTasks: 1,
        completedTasks: 3,
        progressPercentage: 75,
        spkId: 'SPK-999',
        cardStatus: 'Expired',
        opportunityActionRoute: 'TrackApplications',
      );

      final json = model.toJson();

      expect(json, {
        'traineeName': 'Ali Ahmed',
        'photoUrl': '/url/to/photo',
        'totalTasks': 4,
        'inProgressTasks': 1,
        'completedTasks': 3,
        'progressPercentage': 75,
        'spkId': 'SPK-999',
        'cardStatus': 'Expired',
        'opportunityActionRoute': 'TrackApplications',
      });
    });
  });
}
