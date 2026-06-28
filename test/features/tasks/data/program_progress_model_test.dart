import 'package:flutter_test/flutter_test.dart';
import 'package:sparko/features/tasks/data/models/program_progress_model.dart';

void main() {
  group('ProgramProgressModel', () {
    test('fromJson parses correct fields and converts progressPercentage to int safely', () {
      final json = {
        'programId': 'prog-1',
        'programName': 'Flutter Training',
        'duration': '10 weeks',
        'progressPercentage': 75.5,
      };

      final model = ProgramProgressModel.fromJson(json);

      expect(model.programId, 'prog-1');
      expect(model.programName, 'Flutter Training');
      expect(model.duration, '10 weeks');
      expect(model.progressPercentage, 75);
    });

    test('fromJson handles null values and missing keys gracefully', () {
      final json = <String, dynamic>{};

      final model = ProgramProgressModel.fromJson(json);

      expect(model.programId, '');
      expect(model.programName, '');
      expect(model.duration, '');
      expect(model.progressPercentage, 0);
    });

    test('toJson serializes correctly', () {
      const model = ProgramProgressModel(
        programId: 'prog-2',
        programName: 'Dart Advanced',
        duration: '3 days',
        progressPercentage: 100,
      );

      final json = model.toJson();

      expect(json, {
        'programId': 'prog-2',
        'programName': 'Dart Advanced',
        'duration': '3 days',
        'progressPercentage': 100,
      });
    });
  });
}
