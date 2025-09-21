class FleetStatus {
  final DateTime lastUpdated;
  final SubscriptionStatus subscription;
  final WeeklyActivity weeklyActivity;
  final WeeklyMileage weeklyMileage;
  final WeeklyTimeSpent weeklyTimeSpent;
  final List<VehicleStatusCount> statusCounts;

  FleetStatus({
    required this.lastUpdated,
    required this.subscription,
    required this.weeklyActivity,
    required this.weeklyMileage,
    required this.weeklyTimeSpent,
    required this.statusCounts,
  });

  factory FleetStatus.fromJson(Map<String, dynamic> json) {
    return FleetStatus(
      lastUpdated: DateTime.parse(json['lastUpdated']),
      subscription: SubscriptionStatus.fromJson(json['subscription']),
      weeklyActivity: WeeklyActivity.fromJson(json['weeklyActivity']),
      weeklyMileage: WeeklyMileage.fromJson(json['weeklyMileage']),
      weeklyTimeSpent: WeeklyTimeSpent.fromJson(json['weeklyTimeSpent']),
      statusCounts:
          (json['statusCounts'] as List)
              .map((e) => VehicleStatusCount.fromJson(e))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lastUpdated': lastUpdated.toIso8601String(),
      'subscription': subscription.toJson(),
      'weeklyActivity': weeklyActivity.toJson(),
      'weeklyMileage': weeklyMileage.toJson(),
      'weeklyTimeSpent': weeklyTimeSpent.toJson(),
      'statusCounts': statusCounts.map((e) => e.toJson()).toList(),
    };
  }
}

class SubscriptionStatus {
  final int active;
  final int expired;

  SubscriptionStatus({required this.active, required this.expired});

  factory SubscriptionStatus.fromJson(Map<String, dynamic> json) {
    return SubscriptionStatus(active: json['active'], expired: json['expired']);
  }

  Map<String, dynamic> toJson() {
    return {'active': active, 'expired': expired};
  }
}

class WeeklyActivity {
  final int driven;
  final int stationary;

  WeeklyActivity({required this.driven, required this.stationary});

  factory WeeklyActivity.fromJson(Map<String, dynamic> json) {
    return WeeklyActivity(
      driven: json['driven'],
      stationary: json['stationary'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'driven': driven, 'stationary': stationary};
  }
}

class WeeklyMileage {
  final int overall;
  final int dailyAverage;

  WeeklyMileage({required this.overall, required this.dailyAverage});

  factory WeeklyMileage.fromJson(Map<String, dynamic> json) {
    return WeeklyMileage(
      overall: json['overall'],
      dailyAverage: json['dailyAverage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'overall': overall, 'dailyAverage': dailyAverage};
  }
}

class WeeklyTimeSpent {
  final Duration driving;
  final Duration dailyAverage;

  WeeklyTimeSpent({required this.driving, required this.dailyAverage});

  factory WeeklyTimeSpent.fromJson(Map<String, dynamic> json) {
    return WeeklyTimeSpent(
      driving: Duration(seconds: json['drivingSeconds']),
      dailyAverage: Duration(seconds: json['dailyAverageSeconds']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'drivingSeconds': driving.inSeconds,
      'dailyAverageSeconds': dailyAverage.inSeconds,
    };
  }
}

class VehicleStatusCount {
  final String status; // "Stationary", "Idling", "Moving", "Offline"
  final int count;
  final double percentage;

  VehicleStatusCount({
    required this.status,
    required this.count,
    required this.percentage,
  });

  factory VehicleStatusCount.fromJson(Map<String, dynamic> json) {
    return VehicleStatusCount(
      status: json['status'],
      count: json['count'],
      percentage: json['percentage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'count': count, 'percentage': percentage};
  }
}
