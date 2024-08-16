// mission.dart
class Mission {
  final String title;
  final int progress;
  final int total;
  final bool isAvailable;

  Mission({
    required this.title,
    required this.progress,
    required this.total,
    this.isAvailable = false,
  });
}
