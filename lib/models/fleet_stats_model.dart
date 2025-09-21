class FleetStats {
  final DateTime lastUpdated;
  final int activeVehicles;
  final int expiredVehicles;
  final int stationaryVehicles;
  final int movingVehicles;
  final int idlingVehicles;
  final int offlineVehicles;
  final double totalMileage;
  final double dailyAverageMileage;
  final Duration totalDrivingTime;
  final Duration dailyAverageDrivingTime;
  final Map<String, VehicleStats> vehicleStats;

  FleetStats({
    required this.lastUpdated,
    required this.activeVehicles,
    required this.expiredVehicles,
    required this.stationaryVehicles,
    required this.movingVehicles,
    required this.idlingVehicles,
    required this.offlineVehicles,
    required this.totalMileage,
    required this.dailyAverageMileage,
    required this.totalDrivingTime,
    required this.dailyAverageDrivingTime,
    required this.vehicleStats,
  });

  factory FleetStats.fromJson(Map<String, dynamic> json) {
    Map<String, VehicleStats> stats = {};
    if (json['vehicleStats'] != null) {
      json['vehicleStats'].forEach((key, value) {
        stats[key] = VehicleStats.fromJson(value);
      });
    }

    return FleetStats(
      lastUpdated: DateTime.parse(json['lastUpdated']),
      activeVehicles: json['activeVehicles'] ?? 0,
      expiredVehicles: json['expiredVehicles'] ?? 0,
      stationaryVehicles: json['stationaryVehicles'] ?? 0,
      movingVehicles: json['movingVehicles'] ?? 0,
      idlingVehicles: json['idlingVehicles'] ?? 0,
      offlineVehicles: json['offlineVehicles'] ?? 0,
      totalMileage: json['totalMileage'] ?? 0.0,
      dailyAverageMileage: json['dailyAverageMileage'] ?? 0.0,
      totalDrivingTime: Duration(seconds: json['totalDrivingTimeSeconds'] ?? 0),
      dailyAverageDrivingTime: Duration(
        seconds: json['dailyAverageDrivingTimeSeconds'] ?? 0,
      ),
      vehicleStats: stats,
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> vehicleStatsJson = {};
    vehicleStats.forEach((key, value) {
      vehicleStatsJson[key] = value.toJson();
    });

    return {
      'lastUpdated': lastUpdated.toIso8601String(),
      'activeVehicles': activeVehicles,
      'expiredVehicles': expiredVehicles,
      'stationaryVehicles': stationaryVehicles,
      'movingVehicles': movingVehicles,
      'idlingVehicles': idlingVehicles,
      'offlineVehicles': offlineVehicles,
      'totalMileage': totalMileage,
      'dailyAverageMileage': dailyAverageMileage,
      'totalDrivingTimeSeconds': totalDrivingTime.inSeconds,
      'dailyAverageDrivingTimeSeconds': dailyAverageDrivingTime.inSeconds,
      'vehicleStats': vehicleStatsJson,
    };
  }
}

class VehicleStats {
  final String vehicleName;
  final int tripCount;
  final double mileage;

  VehicleStats({
    required this.vehicleName,
    required this.tripCount,
    required this.mileage,
  });

  factory VehicleStats.fromJson(Map<String, dynamic> json) {
    return VehicleStats(
      vehicleName: json['vehicleName'],
      tripCount: json['tripCount'] ?? 0,
      mileage: json['mileage'] ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'vehicleName': vehicleName,
      'tripCount': tripCount,
      'mileage': mileage,
    };
  }
}
