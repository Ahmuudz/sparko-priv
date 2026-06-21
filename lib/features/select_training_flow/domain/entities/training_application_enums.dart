enum TrainingProgramType {
  cooperative('Cooperative'),
  internship('Internship'),
  qualification('Qualification'),
  professional('Professional');

  const TrainingProgramType(this.value);

  final String value;
}

enum ProgramDuration {
  oneMonth('OneMonth'),
  threeMonths('ThreeMonths'),
  sixMonths('SixMonths'),
  oneYear('OneYear');

  const ProgramDuration(this.value);

  final String value;

  static ProgramDuration fromValue(String value) {
    return ProgramDuration.values.firstWhere(
      (duration) => duration.value == value,
      orElse: () => ProgramDuration.oneMonth,
    );
  }
}

enum TrainingDocumentType {
  nationalId('NationalId'),
  recommendationLetter('RecommendationLetter'),
  cv('CV');

  const TrainingDocumentType(this.value);

  final String value;
}

enum GeographicScope {
  allCities('AllCities'),
  myCity('MyCity');

  const GeographicScope(this.value);

  final String value;
}

enum PreferenceStatus {
  pending('Pending'),
  pendingPayment('PendingPayment'),
  approved('Approved'),
  rejected('Rejected');

  const PreferenceStatus(this.value);

  final String value;

  static PreferenceStatus fromValue(String value) {
    return PreferenceStatus.values.firstWhere(
      (status) => status.value.toLowerCase() == value.toLowerCase(),
      orElse: () => PreferenceStatus.pending,
    );
  }
}
