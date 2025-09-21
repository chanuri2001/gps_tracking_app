import 'package:flutter/material.dart';
import '../models/sensor_data_model.dart';
import '../widgets/sensor_card.dart';

class VehicleDetailsScreen extends StatefulWidget {
  final String vehicleId;

  const VehicleDetailsScreen({Key? key, required this.vehicleId})
    : super(key: key);

  @override
  State<VehicleDetailsScreen> createState() => _VehicleDetailsScreenState();
}

class _VehicleDetailsScreenState extends State<VehicleDetailsScreen> {
  // Mock sensor data
  late SensorData sensorData;

  @override
  void initState() {
    super.initState();
    // Initialize with mock data
    sensorData = SensorData(
      vehicleId: widget.vehicleId,
      vehicleBatteryVoltage: 14.537,
      gsmSignalStrength: 80,
      backupBatteryVoltage: 3.96,
      ignitionStatus: false,
      vehicleConnectionStatus: true,
      output1Status: true,
      output2Status: false,
      barometricPressure: 100.0,
      coolantTemperature: 90.0,
      intakeAirTemperature: 30.0,
      intakeManifoldPressure: 99.0,
      odometer: 2123.0,
      engineLoad: 2123.0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildVehicleSelector(),
          _buildSensorSection('Internal Sensors', [
            SensorCard(
              title: 'Vehicle Battery',
              icon: Icons.bolt,
              value: '${sensorData.vehicleBatteryVoltage} V',
              valueColor: Colors.green,
            ),
            SensorCard(
              title: 'GSM',
              icon: Icons.network_cell,
              value: '${sensorData.gsmSignalStrength}%',
              valueColor: Colors.green,
            ),
            SensorCard(
              title: 'Backup Battery',
              icon: Icons.battery_full,
              value: '${sensorData.backupBatteryVoltage} V',
              valueColor: Colors.red,
            ),
            SensorCard(
              title: 'Ignition',
              icon: Icons.car_repair,
              value: sensorData.ignitionStatus ? 'On' : 'Off',
              valueColor: sensorData.ignitionStatus ? Colors.green : Colors.red,
            ),
          ]),
          _buildSensorSection('Input & Output Sensors', [
            SensorCard(
              title: 'Verhicle Connection',
              icon: Icons.settings_input_component,
              value:
                  sensorData.vehicleConnectionStatus ? 'Plugged' : 'Unplugged',
              valueColor: Colors.black87,
            ),
            SensorCard(
              title: 'Output 1',
              icon: Icons.settings_input_component,
              value: sensorData.output1Status ? 'On' : 'Off',
              valueColor: sensorData.output1Status ? Colors.green : Colors.red,
            ),
            SensorCard(
              title: 'Output 2',
              icon: Icons.settings_input_component,
              value: sensorData.output2Status ? 'On' : 'Off',
              valueColor: sensorData.output2Status ? Colors.green : Colors.red,
            ),
          ]),
          Stack(
            children: [
              _buildSensorSection('Others Sensors', [
                SensorCard(
                  title: 'Barometric Pressure',
                  icon: Icons.settings_input_component,
                  value: '${sensorData.barometricPressure.toInt()} kPa',
                  valueColor: Colors.black87,
                ),
                SensorCard(
                  title: 'Coolant Temp.',
                  icon: Icons.ac_unit,
                  value: '${sensorData.coolantTemperature.toInt()} C',
                  valueColor: Colors.black87,
                ),
                SensorCard(
                  title: 'Intake Air Temp.',
                  icon: Icons.settings_input_component,
                  value: '${sensorData.intakeAirTemperature.toInt()} C',
                  valueColor: Colors.black87,
                ),
                SensorCard(
                  title: 'Intake Manifold Pressure',
                  icon: Icons.settings_input_component,
                  value: '${sensorData.intakeManifoldPressure.toInt()} kPa',
                  valueColor: Colors.black87,
                ),
                SensorCard(
                  title: 'Odometer',
                  icon: Icons.settings_input_component,
                  value: '${sensorData.odometer.toInt()} mi',
                  valueColor: Colors.black87,
                ),
                SensorCard(
                  title: 'Engine Load',
                  icon: Icons.settings_input_component,
                  value: '${sensorData.engineLoad.toInt()} mi',
                  valueColor: Colors.black87,
                ),
              ]),
              Positioned(
                top: 20,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 16,
                  ),
                  color: const Color(0xFF2C3E50),
                  child: const Text(
                    'COOLANT TEMP: 90 C',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVehicleSelector() {
    return Container(
      height: 80,
      color: Colors.white,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        children: [
          _buildVehicleItem('BMW X5', Icons.directions_car, Colors.amber, true),
          _buildVehicleItem(
            'John Doe',
            Icons.local_shipping,
            Colors.green,
            false,
          ),
          _buildVehicleItem(
            'Mercedes',
            Icons.directions_car,
            Colors.blue,
            false,
          ),
          _buildVehicleItem(
            'Audi R8',
            Icons.directions_car,
            Colors.lightBlue,
            false,
          ),
        ],
      ),
    );
  }

  Widget _buildVehicleItem(
    String name,
    IconData icon,
    Color color,
    bool isSelected,
  ) {
    return Container(
      width: 80,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 4),
          Text(
            name,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildSensorSection(String title, List<Widget> sensors) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: ExpansionTile(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        initiallyExpanded: true,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: sensors,
            ),
          ),
        ],
      ),
    );
  }
}
