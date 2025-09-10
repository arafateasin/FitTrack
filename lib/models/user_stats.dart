class UserStats {
  final int workoutsCompleted;
  final int totalMinutes;
  final int caloriesBurned;
  final double averageWorkoutDuration;

  UserStats({
    required this.workoutsCompleted,
    required this.totalMinutes,
    required this.caloriesBurned,
    required this.averageWorkoutDuration,
  });

  Map<String, dynamic> toJson() {
    return {
      'workoutsCompleted': workoutsCompleted,
      'totalMinutes': totalMinutes,
      'caloriesBurned': caloriesBurned,
      'averageWorkoutDuration': averageWorkoutDuration,
    };
  }

  factory UserStats.fromJson(Map<String, dynamic> json) {
    return UserStats(
      workoutsCompleted: json['workoutsCompleted'],
      totalMinutes: json['totalMinutes'],
      caloriesBurned: json['caloriesBurned'],
      averageWorkoutDuration: json['averageWorkoutDuration'],
    );
  }
}
