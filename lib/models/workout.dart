class Workout {
  final String id;
  final String name;
  final String type;
  final String duration;
  final int calories;
  final String time;
  final String iconName;
  final String color;

  Workout({
    required this.id,
    required this.name,
    required this.type,
    required this.duration,
    required this.calories,
    required this.time,
    required this.iconName,
    required this.color,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'duration': duration,
      'calories': calories,
      'time': time,
      'iconName': iconName,
      'color': color,
    };
  }

  factory Workout.fromJson(Map<String, dynamic> json) {
    return Workout(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      duration: json['duration'],
      calories: json['calories'],
      time: json['time'],
      iconName: json['iconName'],
      color: json['color'],
    );
  }
}
