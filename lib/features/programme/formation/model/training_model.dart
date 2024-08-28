class TrainingModel {
  final String id;
  final String title;
  final String description;
  final List<String> whatYouWillLearn;
  final List<String> courseContent;

  TrainingModel({
    required this.id,
    required this.title,
    required this.description,
    required this.whatYouWillLearn,
    required this.courseContent,
  });

  factory TrainingModel.fromJson(Map<String, dynamic> json) {
    return TrainingModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      whatYouWillLearn: List<String>.from(json['whatYouWillLearn'] ?? []),
      courseContent: List<String>.from(json['courseContent'] ?? []),
    );
  }
}
