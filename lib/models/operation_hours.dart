class OperationHours {
  final List<DailyOperationHours> weeklyHours;
  final String period; // "Daily", "Weekly", "Monthly"

  OperationHours({required this.weeklyHours, required this.period});

  factory OperationHours.fromJson(Map<String, dynamic> json) {
    return OperationHours(
      weeklyHours:
          (json['weeklyHours'] as List)
              .map((e) => DailyOperationHours.fromJson(e))
              .toList(),
      period: json['period'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'weeklyHours': weeklyHours.map((e) => e.toJson()).toList(),
      'period': period,
    };
  }
}

class DailyOperationHours {
  final String day; // "Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"
  final List<HourlyData> hourlyData;

  DailyOperationHours({required this.day, required this.hourlyData});

  factory DailyOperationHours.fromJson(Map<String, dynamic> json) {
    return DailyOperationHours(
      day: json['day'],
      hourlyData:
          (json['hourlyData'] as List)
              .map((e) => HourlyData.fromJson(e))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'hourlyData': hourlyData.map((e) => e.toJson()).toList(),
    };
  }
}

class HourlyData {
  final int hour;
  final int mileage;
  final int intensity; // 0-5 for heatmap intensity

  HourlyData({
    required this.hour,
    required this.mileage,
    required this.intensity,
  });

  factory HourlyData.fromJson(Map<String, dynamic> json) {
    return HourlyData(
      hour: json['hour'],
      mileage: json['mileage'],
      intensity: json['intensity'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'hour': hour, 'mileage': mileage, 'intensity': intensity};
  }
}
