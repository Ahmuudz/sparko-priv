

/// Model for the `GET /api/digital-cards/me` response `data` object.
class DigitalCard {
  const DigitalCard({
    required this.spkId,
    required this.traineeName,
    required this.photoUrl,
    required this.organizationName,
    required this.roleTitle,
    required this.status,
    required this.classification,
    required this.verificationUrl,
  });

  final String spkId;
  final String traineeName;
  final String photoUrl;
  final String organizationName;
  final String roleTitle;
  final String status;
  final String classification;
  final String verificationUrl;

  /// Whether the card status represents an active training programme.
  bool get isActive => status.toLowerCase() == 'active';

  factory DigitalCard.fromJson(Map<String, dynamic> json) {
    return DigitalCard(
      spkId: json['spkId'] as String? ?? '',
      traineeName: json['traineeName'] as String? ?? '',
      photoUrl: json['photoUrl'] as String? ?? '',
      organizationName: json['organizationName'] as String? ?? '',
      roleTitle: json['roleTitle'] as String? ?? '',
      status: json['status'] as String? ?? '',
      classification: json['classification'] as String? ?? '',
      verificationUrl: json['verificationUrl'] as String? ?? '',
    );
  }
}

/// Model for the `GET /api/digital-cards/{spkId}/verify` response `data` object.
class DigitalCardVerification {
  const DigitalCardVerification({
    required this.spkId,
    required this.traineeName,
    required this.photoUrl,
    required this.status,
    required this.programName,
    required this.programType,
    required this.organizationName,
    required this.universityName,
    required this.startDate,
    required this.endDate,
    required this.duration,
    required this.location,
    required this.trainingLocationLink,
    required this.supervisorName,
    required this.evaluatorName,
  });

  final String spkId;
  final String traineeName;
  final String photoUrl;
  final String status;
  final String programName;
  final String programType;
  final String organizationName;
  final String universityName;
  final String startDate;
  final String endDate;
  final String duration;
  final String location;
  final String trainingLocationLink;
  final String supervisorName;
  final String evaluatorName;

  factory DigitalCardVerification.fromJson(Map<String, dynamic> json) {
    return DigitalCardVerification(
      spkId: json['spkId'] as String? ?? '',
      traineeName: json['traineeName'] as String? ?? '',
      photoUrl: json['photoUrl'] as String? ?? '',
      status: json['status'] as String? ?? '',
      programName: json['programName'] as String? ?? '',
      programType: json['programType'] as String? ?? '',
      organizationName: json['organizationName'] as String? ?? '',
      universityName: json['universityName'] as String? ?? '',
      startDate: json['startDate'] as String? ?? '',
      endDate: json['endDate'] as String? ?? '',
      duration: json['duration'] as String? ?? '',
      location: json['location'] as String? ?? '',
      trainingLocationLink: json['trainingLocationLink'] as String? ?? '',
      supervisorName: json['supervisorName'] as String? ?? '',
      evaluatorName: json['evaluatorName'] as String? ?? '',
    );
  }
}
