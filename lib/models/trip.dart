class Trip {
  final String id;
  final String vehicleId;
  final String vehicleName;
  final String? routeName;
  final DateTime startTime;
  final DateTime endTime;
  final double routeLength;
  final Duration tripTime;
  final double averageSpeed;
  final double topSpeed;
  final List<TripPoint> points;
  final List<TripEvent> events;

  Trip({
    required this.id,
    required this.vehicleId,
    required this.vehicleName,
    this.routeName,
    required this.startTime,
    required this.endTime,
    required this.routeLength,
    required this.tripTime,
    required this.averageSpeed,
    required this.topSpeed,
    required this.points,
    required this.events,
  });

  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      id: json['id'],
      vehicleId: json['vehicleId'],
      vehicleName: json['vehicleName'],
      routeName: json['routeName'],
      startTime: DateTime.parse(json['startTime']),
      endTime: DateTime.parse(json['endTime']),
      routeLength: json['routeLength'],
      tripTime: Duration(seconds: json['tripTimeSeconds']),
      averageSpeed: json['averageSpeed'],
      topSpeed: json['topSpeed'],
      points:
          (json['points'] as List).map((e) => TripPoint.fromJson(e)).toList(),
      events:
          (json['events'] as List).map((e) => TripEvent.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'vehicleId': vehicleId,
      'vehicleName': vehicleName,
      'routeName': routeName,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'routeLength': routeLength,
      'tripTimeSeconds': tripTime.inSeconds,
      'averageSpeed': averageSpeed,
      'topSpeed': topSpeed,
      'points': points.map((e) => e.toJson()).toList(),
      'events': events.map((e) => e.toJson()).toList(),
    };
  }
}

class TripPoint {
  final double latitude;
  final double longitude;
  final DateTime timestamp;
  final double? speed;
  final Map<String, dynamic>? additionalData;

  TripPoint({
    required this.latitude,
    required this.longitude,
    required this.timestamp,
    this.speed,
    this.additionalData,
  });

  factory TripPoint.fromJson(Map<String, dynamic> json) {
    return TripPoint(
      latitude: json['latitude'],
      longitude: json['longitude'],
      timestamp: DateTime.parse(json['timestamp']),
      speed: json['speed'],
      additionalData: json['additionalData'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'timestamp': timestamp.toIso8601String(),
      'speed': speed,
      'additionalData': additionalData,
    };
  }
}

class TripEvent {
  final String type; // "start", "stop", "alert", etc.
  final DateTime timestamp;
  final double latitude;
  final double longitude;
  final Map<String, dynamic>? details;

  TripEvent({
    required this.type,
    required this.timestamp,
    required this.latitude,
    required this.longitude,
    this.details,
  });

  factory TripEvent.fromJson(Map<String, dynamic> json) {
    return TripEvent(
      type: json['type'],
      timestamp: DateTime.parse(json['timestamp']),
      latitude: json['latitude'],
      longitude: json['longitude'],
      details: json['details'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'timestamp': timestamp.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
      'details': details,
    };
  }
}
