class VehicleSensors {
  final String vehicleId;
  final String vehicleName;
  final Map<String, SensorCategory> categories;

  VehicleSensors({
    required this.vehicleId,
    required this.vehicleName,
    required this.categories,
  });

  factory VehicleSensors.fromJson(Map<String, dynamic> json) {
    Map<String, SensorCategory> categories = {};
    json['categories'].forEach((key, value) {
      categories[key] = SensorCategory.fromJson(value);
    });

    return VehicleSensors(
      vehicleId: json['vehicleId'],
      vehicleName: json['vehicleName'],
      categories: categories,
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> categoriesJson = {};
    categories.forEach((key, value) {
      categoriesJson[key] = value.toJson();
    });

    return {
      'vehicleId': vehicleId,
      'vehicleName': vehicleName,
      'categories': categoriesJson,
    };
  }
}

class SensorCategory {
  final String name;
  final Map<String, Sensor> sensors;

  SensorCategory({required this.name, required this.sensors});

  factory SensorCategory.fromJson(Map<String, dynamic> json) {
    Map<String, Sensor> sensors = {};
    json['sensors'].forEach((key, value) {
      sensors[key] = Sensor.fromJson(value);
    });

    return SensorCategory(name: json['name'], sensors: sensors);
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> sensorsJson = {};
    sensors.forEach((key, value) {
      sensorsJson[key] = value.toJson();
    });

    return {'name': name, 'sensors': sensorsJson};
  }
}

class Sensor {
  final String name;
  final String value;
  final String? unit;
  final String? status; // "On", "Off", "Plugged", etc.
  final String? iconType;
  final String? colorStatus; // "normal", "warning", "error"

  Sensor({
    required this.name,
    required this.value,
    this.unit,
    this.status,
    this.iconType,
    this.colorStatus,
  });

  factory Sensor.fromJson(Map<String, dynamic> json) {
    return Sensor(
      name: json['name'],
      value: json['value'],
      unit: json['unit'],
      status: json['status'],
      iconType: json['iconType'],
      colorStatus: json['colorStatus'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'value': value,
      'unit': unit,
      'status': status,
      'iconType': iconType,
      'colorStatus': colorStatus,
    };
  }
}
