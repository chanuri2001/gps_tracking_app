class Vehicle {
  final String id;
  final String name;
  final String type;
  final String address;
  final double latitude;
  final double longitude;
  final String status;
  final double speed;
  final DateTime lastUpdated;
  final int tripCount;
  final double mileage;
  final Map<String, dynamic> sensors;

  Vehicle({
    required this.id,
    required this.name,
    required this.type,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.status,
    required this.speed,
    required this.lastUpdated,
    required this.tripCount,
    required this.mileage,
    required this.sensors,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      address: json['address'] ?? '',
      latitude: json['latitude'] ?? 0.0,
      longitude: json['longitude'] ?? 0.0,
      status: json['status'] ?? 'Unknown',
      speed: json['speed'] ?? 0.0,
      lastUpdated: DateTime.parse(
        json['lastUpdated'] ?? DateTime.now().toIso8601String(),
      ),
      tripCount: json['tripCount'] ?? 0,
      mileage: json['mileage'] ?? 0.0,
      sensors: json['sensors'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'status': status,
      'speed': speed,
      'lastUpdated': lastUpdated.toIso8601String(),
      'tripCount': tripCount,
      'mileage': mileage,
      'sensors': sensors,
    };
  }
}
