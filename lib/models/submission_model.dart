class SubmissionModel {
  final String questionnaireId;
  final DateTime submittedAt;
  final double lat;
  final double lng;
  final Map<int, String> answers;

  SubmissionModel({
    required this.questionnaireId,
    required this.submittedAt,
    required this.lat,
    required this.lng,
    required this.answers,
  });

  Map<String, dynamic> toMap() => {
    'questionnaireId': questionnaireId,
    'submittedAt': submittedAt.toIso8601String(),
    'lat': lat,
    'lng': lng,
    'answers': answers,
  };

  factory SubmissionModel.fromMap(Map map) {
    return SubmissionModel(
      questionnaireId: map['questionnaireId'],
      submittedAt: DateTime.parse(map['submittedAt']),
      lat: map['lat'],
      lng: map['lng'],
      answers: Map<int, String>.from(map['answers']),
    );
  }
}