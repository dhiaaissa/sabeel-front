class Mission {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String place;

  Mission({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.place,
  });

  factory Mission.fromJson(Map<String, dynamic> json) {
    return Mission(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      date: DateTime.parse(json['date']),
      place: json['place'],
    );
  }
}
