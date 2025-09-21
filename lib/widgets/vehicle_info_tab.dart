import 'package:flutter/material.dart';

class VehicleInfoTab extends StatefulWidget {
  const VehicleInfoTab({Key? key}) : super(key: key);

  @override
  State<VehicleInfoTab> createState() => _VehicleInfoTabState();
}

class _VehicleInfoTabState extends State<VehicleInfoTab> {
  // Dummy data for vehicles
  final List<Map<String, dynamic>> vehicles = [
    {
      'name': 'BMW X5',
      'status': 'Active',
      'driver': 'John Smith',
      'location': 'Matara',
      'fuelLevel': 75,
      'mileage': 12500,
    },
    {
      'name': 'Mercedes Benz',
      'status': 'Active',
      'driver': 'Jane Doe',
      'location': 'Colombo',
      'fuelLevel': 45,
      'mileage': 8700,
    },
    {
      'name': 'Audi Q7',
      'status': 'Maintenance',
      'driver': 'Mike Johnson',
      'location': 'Service Center',
      'fuelLevel': 90,
      'mileage': 15200,
    },
    {
      'name': 'Tesla Model S',
      'status': 'Charging',
      'driver': 'Sarah Williams',
      'location': 'Charging Station',
      'fuelLevel': 30,
      'mileage': 5600,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12.0), // Reduced padding
      children: [
        _buildVehicleStatusSummary(),
        const SizedBox(height: 16),
        _buildVehicleList(),
      ],
    );
  }

  Widget _buildVehicleStatusSummary() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12.0), // Reduced padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // Use minimum space needed
          children: [
            const Text(
              'Vehicle Status Overview',
              style: TextStyle(
                fontSize: 16, // Reduced font size
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12), // Reduced spacing
            Row(
              children: [
                Expanded(
                  child: _buildStatusCard(
                    'Active',
                    '2',
                    Colors.green,
                    Icons.check_circle,
                  ),
                ),
                const SizedBox(width: 8), // Reduced spacing
                Expanded(
                  child: _buildStatusCard(
                    'Maintenance',
                    '1',
                    Colors.orange,
                    Icons.build,
                  ),
                ),
                const SizedBox(width: 8), // Reduced spacing
                Expanded(
                  child: _buildStatusCard(
                    'Charging',
                    '1',
                    Colors.blue,
                    Icons.battery_charging_full,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12), // Reduced spacing
            Container(
              padding: const EdgeInsets.all(8), // Reduced padding
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Colors.blue[700],
                    size: 16, // Smaller icon
                  ),
                  const SizedBox(width: 8), // Reduced spacing
                  Expanded(
                    child: Text(
                      'One vehicle is due for maintenance',
                      style: TextStyle(
                        color: Colors.blue[700],
                        fontSize: 12, // Reduced font size
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard(
    String status,
    String count,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(12), // Reduced padding
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Use minimum space needed
        children: [
          Icon(
            icon,
            color: color,
            size: 20, // Smaller icon
          ),
          const SizedBox(height: 6), // Reduced spacing
          Text(
            count,
            style: TextStyle(
              fontSize: 18, // Reduced font size
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 2), // Reduced spacing
          Text(
            status,
            style: TextStyle(
              fontSize: 10, // Reduced font size
              color: color,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildVehicleList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min, // Use minimum space needed
      children: [
        const Text(
          'Vehicle Details',
          style: TextStyle(
            fontSize: 16, // Reduced font size
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12), // Reduced spacing
        ...vehicles.map((vehicle) => _buildVehicleCard(vehicle)),
      ],
    );
  }

  Widget _buildVehicleCard(Map<String, dynamic> vehicle) {
    Color statusColor;
    IconData statusIcon;

    switch (vehicle['status']) {
      case 'Active':
        statusColor = Colors.green;
        statusIcon = Icons.check_circle;
        break;
      case 'Maintenance':
        statusColor = Colors.orange;
        statusIcon = Icons.build;
        break;
      case 'Charging':
        statusColor = Colors.blue;
        statusIcon = Icons.battery_charging_full;
        break;
      default:
        statusColor = Colors.grey;
        statusIcon = Icons.help_outline;
    }

    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12), // Reduced margin
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12), // Reduced padding
        child: Column(
          mainAxisSize: MainAxisSize.min, // Use minimum space needed
          children: [
            Row(
              children: [
                Container(
                  width: 40, // Smaller size
                  height: 40, // Smaller size
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.directions_car,
                    size: 24, // Smaller icon
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(width: 12), // Reduced spacing
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        vehicle['name'],
                        style: const TextStyle(
                          fontSize: 16, // Reduced font size
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Driver: ${vehicle['driver']}',
                        style: TextStyle(
                          fontSize: 12, // Reduced font size
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ), // Reduced padding
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: statusColor.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min, // Use minimum space needed
                    children: [
                      Icon(
                        statusIcon,
                        size: 12, // Smaller icon
                        color: statusColor,
                      ),
                      const SizedBox(width: 4), // Reduced spacing
                      Text(
                        vehicle['status'],
                        style: TextStyle(
                          fontSize: 10, // Reduced font size
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12), // Reduced spacing
            const Divider(height: 1),
            const SizedBox(height: 12), // Reduced spacing
            Row(
              children: [
                Expanded(
                  child: _buildVehicleInfoItem(
                    'Location',
                    vehicle['location'],
                    Icons.location_on,
                  ),
                ),
                Expanded(
                  child: _buildVehicleInfoItem(
                    'Fuel Level',
                    '${vehicle['fuelLevel']}%',
                    Icons.local_gas_station,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8), // Reduced spacing
            Row(
              children: [
                Expanded(
                  child: _buildVehicleInfoItem(
                    'Mileage',
                    '${vehicle['mileage']} mi',
                    Icons.speed,
                  ),
                ),
                const Expanded(
                  child: SizedBox(), // Empty space for alignment
                ),
              ],
            ),
            const SizedBox(height: 12), // Reduced spacing
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: () {
                    // View vehicle details
                  },
                  icon: const Icon(Icons.visibility, size: 16), // Smaller icon
                  label: const Text(
                    'View Details',
                    style: TextStyle(fontSize: 12), // Reduced font size
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ), // Reduced padding
                  ),
                ),
                const SizedBox(width: 8), // Reduced spacing
                TextButton.icon(
                  onPressed: () {
                    // Track vehicle
                  },
                  icon: const Icon(Icons.map, size: 16), // Smaller icon
                  label: const Text(
                    'Track',
                    style: TextStyle(fontSize: 12), // Reduced font size
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ), // Reduced padding
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVehicleInfoItem(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          size: 14, // Smaller icon
          color: Colors.grey[600],
        ),
        const SizedBox(width: 6), // Reduced spacing
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 10, // Reduced font size
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 2), // Reduced spacing
              Text(
                value,
                style: const TextStyle(
                  fontSize: 12, // Reduced font size
                  fontWeight: FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
