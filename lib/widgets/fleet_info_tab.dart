import 'package:flutter/material.dart';

class FleetInfoTab extends StatefulWidget {
  const FleetInfoTab({Key? key}) : super(key: key);

  @override
  State<FleetInfoTab> createState() => _FleetInfoTabState();
}

class _FleetInfoTabState extends State<FleetInfoTab> {
  // Dummy data for vehicle stats
  final Map<String, VehicleStats> vehicleStats = {
    'Vehicle A': VehicleStats(tripCount: 10, mileage: 500),
    'Vehicle B': VehicleStats(tripCount: 15, mileage: 750),
    'Vehicle C': VehicleStats(tripCount: 8, mileage: 400),
    'Vehicle D': VehicleStats(tripCount: 12, mileage: 600),
    'Vehicle E': VehicleStats(tripCount: 20, mileage: 1000),
    'Vehicle F': VehicleStats(tripCount: 5, mileage: 250),
    'Vehicle G': VehicleStats(tripCount: 18, mileage: 900),
    'Vehicle H': VehicleStats(tripCount: 7, mileage: 350),
    'Vehicle I': VehicleStats(tripCount: 14, mileage: 700),
    'Vehicle J': VehicleStats(tripCount: 11, mileage: 550),
  };

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12.0), // Reduced padding
      children: [
        _buildTripsAndMileageCard(),
        const SizedBox(height: 16),
        _buildVehicleStatsTable(),
      ],
    );
  }

  Widget _buildTripsAndMileageCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12.0), // Reduced padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // Use minimum space needed
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Trips and Mileage',
                  style: TextStyle(
                    fontSize: 16, // Reduced font size
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ), // Reduced padding
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Last 25 Days',
                    style: TextStyle(
                      fontSize: 10, // Reduced font size
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12), // Reduced spacing
            SizedBox(
              height: 150, // Fixed height, reduced from 180
              child: _buildGraph(),
            ),
            const SizedBox(height: 8), // Reduced spacing
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildLegendItem('Trips', Colors.blue),
                const SizedBox(width: 24),
                _buildLegendItem('Mileage', Colors.green),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGraph() {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey[300]!),
          left: BorderSide(color: Colors.grey[300]!),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(
          25,
          (index) => Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 1,
              ), // Reduced padding
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Trip bar - with constrained height
                  Container(
                    height: (30 + (index % 5) * 10.0).clamp(
                      0.0,
                      70.0,
                    ), // Constrained height
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(2), // Smaller radius
                      ),
                    ),
                  ),
                  const SizedBox(height: 2), // Minimal spacing
                  // Mileage bar - with constrained height
                  Container(
                    height: (20 + (index % 7) * 8.0).clamp(
                      0.0,
                      50.0,
                    ), // Constrained height
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(2), // Smaller radius
                      ),
                    ),
                  ),
                  const SizedBox(height: 2), // Minimal spacing
                  // Date label - Using a more compact representation
                  Text(
                    '${index + 1}',
                    style: TextStyle(
                      fontSize: 8, // Smaller font size
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 12, // Smaller size
          height: 12, // Smaller size
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2), // Smaller radius
          ),
        ),
        const SizedBox(width: 4), // Reduced spacing
        Text(
          label,
          style: const TextStyle(
            fontSize: 12, // Smaller font size
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildVehicleStatsTable() {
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
              'Vehicle Statistics',
              style: TextStyle(
                fontSize: 16, // Reduced font size
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12), // Reduced spacing
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 12,
              ), // Reduced padding
              child: Row(
                children: const [
                  Expanded(
                    flex: 2,
                    child: Text(
                      'Vehicle',
                      style: TextStyle(
                        fontSize: 12, // Reduced font size
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Trips',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12, // Reduced font size
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Mileage',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12, // Reduced font size
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4), // Reduced spacing
            // Use a ListView.builder with a fixed height for the table rows
            Container(
              constraints: const BoxConstraints(
                maxHeight: 300,
              ), // Constrain height
              child: ListView.builder(
                shrinkWrap: true,
                physics: const ClampingScrollPhysics(),
                itemCount: vehicleStats.length,
                itemBuilder: (context, index) {
                  final entry = vehicleStats.entries.elementAt(index);
                  return _buildVehicleStatRow(
                    entry.key,
                    entry.value.tripCount,
                    entry.value.mileage,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVehicleStatRow(String vehicle, int trips, int mileage) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 8,
        horizontal: 12,
      ), // Reduced padding
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Container(
                  width: 20, // Smaller size
                  height: 20, // Smaller size
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Icon(
                    Icons.directions_car,
                    size: 14, // Smaller icon
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 6), // Reduced spacing
                Expanded(
                  child: Text(
                    vehicle,
                    style: const TextStyle(
                      fontSize: 12, // Reduced font size
                      fontWeight: FontWeight.w500,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Text(
              '$trips',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12, // Reduced font size
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              '$mileage mi',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12, // Reduced font size
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class VehicleStats {
  final int tripCount;
  final int mileage;

  VehicleStats({required this.tripCount, required this.mileage});
}
