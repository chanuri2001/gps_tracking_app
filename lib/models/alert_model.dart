enum AlertType {
  movement,
  ignition,
  overSpeed,
  underSpeed,
  speedViolation,
  engineIdling,
  zone,
  vibration,
  lowBattery,
  hardCornering,
  harshAcceleration,
  hardBraking,
  powerCut,
  crash,
}

class Alert {
  final String id;
  final String vehicleId;
  final String vehicleName;
  final AlertType type;
  final String description;
  final DateTime timestamp;
  final double? latitude;
  final double? longitude;
  final String? location;
  final bool isActive;

  Alert({
    required this.id,
    required this.vehicleId,
    required this.vehicleName,
    required this.type,
    required this.description,
    required this.timestamp,
    this.latitude,
    this.longitude,
    this.location,
    this.isActive = true,
  });

  factory Alert.fromJson(Map<String, dynamic> json) {
    return Alert(
      id: json['id'],
      vehicleId: json['vehicleId'],
      vehicleName: json['vehicleName'],
      type: AlertType.values.firstWhere(
        (e) => e.toString() == 'AlertType.${json['type']}',
        orElse: () => AlertType.movement,
      ),
      description: json['description'],
      timestamp: DateTime.parse(json['timestamp']),
      latitude: json['latitude'],
      longitude: json['longitude'],
      location: json['location'],
      isActive: json['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'vehicleId': vehicleId,
      'vehicleName': vehicleName,
      'type': type.toString().split('.').last,
      'description': description,
      'timestamp': timestamp.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
      'location': location,
      'isActive': isActive,
    };
  }

  String get typeDisplayName {
    switch (type) {
      case AlertType.movement:
        return 'Movement Alert';
      case AlertType.ignition:
        return 'Ignition Alert';
      case AlertType.overSpeed:
        return 'Over Speed Alert';
      case AlertType.underSpeed:
        return 'Under Speed Alert';
      case AlertType.speedViolation:
        return 'Speed Violation';
      case AlertType.engineIdling:
        return 'Engine Idling';
      case AlertType.zone:
        return 'Zone Alert';
      case AlertType.vibration:
        return 'Vibration Alert';
      case AlertType.lowBattery:
        return 'Low Battery';
      case AlertType.hardCornering:
        return 'Hard Cornering';
      case AlertType.harshAcceleration:
        return 'Harsh Acceleration';
      case AlertType.hardBraking:
        return 'Hard Braking';
      case AlertType.powerCut:
        return 'Power Cut Alert';
      case AlertType.crash:
        return 'Crash Detection';
    }
  }

  String get iconName {
    switch (type) {
      case AlertType.movement:
        return 'car';
      case AlertType.ignition:
        return 'power';
      case AlertType.overSpeed:
      case AlertType.underSpeed:
      case AlertType.speedViolation:
        return 'speedometer';
      case AlertType.engineIdling:
        return 'engine';
      case AlertType.zone:
        return 'map_marker';
      case AlertType.vibration:
        return 'vibrate';
      case AlertType.lowBattery:
        return 'battery_low';
      case AlertType.hardCornering:
        return 'turn';
      case AlertType.harshAcceleration:
        return 'trending_up';
      case AlertType.hardBraking:
        return 'trending_down';
      case AlertType.powerCut:
        return 'power_off';
      case AlertType.crash:
        return 'car_crash';
    }
  }
}
