class VehicleNotification {
  final String id;
  final String vehicleId;
  final String vehicleName;
  final String type;
  final String alertType;
  final DateTime timestamp;
  final double? latitude;
  final double? longitude;
  final String? location;
  final Map<String, dynamic>? details;

  VehicleNotification({
    required this.id,
    required this.vehicleId,
    required this.vehicleName,
    required this.type,
    required this.alertType,
    required this.timestamp,
    this.latitude,
    this.longitude,
    this.location,
    this.details,
  });

  factory VehicleNotification.fromJson(Map<String, dynamic> json) {
    return VehicleNotification(
      id: json['id'],
      vehicleId: json['vehicleId'],
      vehicleName: json['vehicleName'],
      type: json['type'],
      alertType: json['alertType'],
      timestamp: DateTime.parse(json['timestamp']),
      latitude: json['latitude'],
      longitude: json['longitude'],
      location: json['location'],
      details: json['details'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'vehicleId': vehicleId,
      'vehicleName': vehicleName,
      'type': type,
      'alertType': alertType,
      'timestamp': timestamp.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
      'location': location,
      'details': details,
    };
  }
}