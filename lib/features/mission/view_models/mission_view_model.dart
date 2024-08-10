

import 'package:sabeel/features/mission/models/mission_model.dart';

class MissionViewModel {
  List<Mission> get currentMissions => [
        Mission(title: 'Weekly loyalty streak', progress: 3, total: 6),
        Mission(title: 'Weekly loyalty streak', progress: 2, total: 6),
      ];

  List<Mission> get availableMissions => [
        Mission(title: 'Social Media Engagement', progress: 0, total: 0, isAvailable: true),
        Mission(title: 'Daily Streak Bonus', progress: 0, total: 0, isAvailable: true),
        Mission(title: 'Interactive Challenges', progress: 0, total: 0, isAvailable: true),
        Mission(title: 'Social Media Challenges', progress: 0, total: 0, isAvailable: true),
      ];
}
