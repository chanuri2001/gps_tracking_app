class SensorData {
  final String vehicleId;
  final double vehicleBatteryVoltage;
  final int gsmSignalStrength;
  final double backupBatteryVoltage;
  final bool ignitionStatus;
  final bool vehicleConnectionStatus;
  final bool output1Status;
  final bool output2Status;
  final double barometricPressure;
  final double coolantTemperature;
  final double intakeAirTemperature;
  final double intakeManifoldPressure;
  final double odometer;
  final double engineLoad;

  SensorData({
    required this.vehicleId,
    required this.vehicleBatteryVoltage,
    required this.gsmSignalStrength,
    required this.backupBatteryVoltage,
    required this.ignitionStatus,
    required this.vehicleConnectionStatus,
    required this.output1Status,
    required this.output2Status,
    required this.barometricPressure,
    required this.coolantTemperature,
    required this.intakeAirTemperature,
    required this.intakeManifoldPressure,
    required this.odometer,
    required this.engineLoad,
  });

  factory SensorData.fromJson(Map<String, dynamic> json) {
    return SensorData(
      vehicleId: json['vehicleId'],
      vehicleBatteryVoltage: json['vehicleBatteryVoltage'] ?? 0.0,
      gsmSignalStrength: json['gsmSignalStrength'] ?? 0,
      backupBatteryVoltage: json['backupBatteryVoltage'] ?? 0.0,
      ignitionStatus: json['ignitionStatus'] ?? false,
      vehicleConnectionStatus: json['vehicleConnectionStatus'] ?? false,
      output1Status: json['output1Status'] ?? false,
      output2Status: json['output2Status'] ?? false,
      barometricPressure: json['barometricPressure'] ?? 0.0,
      coolantTemperature: json['coolantTemperature'] ?? 0.0,
      intakeAirTemperature: json['intakeAirTemperature'] ?? 0.0,
      intakeManifoldPressure: json['intakeManifoldPressure'] ?? 0.0,
      odometer: json['odometer'] ?? 0.0,
      engineLoad: json['engineLoad'] ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'vehicleId': vehicleId,
      'vehicleBatteryVoltage': vehicleBatteryVoltage,
      'gsmSignalStrength': gsmSignalStrength,
      'backupBatteryVoltage': backupBatteryVoltage,
      'ignitionStatus': ignitionStatus,
      'vehicleConnectionStatus': vehicleConnectionStatus,
      'output1Status': output1Status,
      'output2Status': output2Status,
      'barometricPressure': barometricPressure,
      'coolantTemperature': coolantTemperature,
      'intakeAirTemperature': intakeAirTemperature,
      'intakeManifoldPressure': intakeManifoldPressure,
      'odometer': odometer,
      'engineLoad': engineLoad,
    };
  }
}
