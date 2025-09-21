import 'package:flutter/material.dart';
import '../widgets/fleet_info_tab.dart';
import '../widgets/vehicle_info_tab.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                'Fleet Management',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[700],
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildSummaryCards(),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 3,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'FLEET INFORMATION'),
                  Tab(text: 'VEHICLE INFORMATION'),
                ],
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13, // Reduced font size
                ),
                unselectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: 13, // Reduced font size
                ),
                labelColor: Colors.blue,
                unselectedLabelColor: Colors.grey,
                indicatorColor: Colors.blue,
                indicatorWeight: 3,
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [FleetInfoTab(), VehicleInfoTab()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Row(
        children: [
          Expanded(
            child: _buildSummaryCard(
              '14',
              'Active Vehicles',
              Icons.directions_car,
              Colors.blue,
            ),
          ),
          const SizedBox(width: 8), // Reduced spacing
          Expanded(
            child: _buildSummaryCard(
              '3',
              'Alerts',
              Icons.warning_amber_rounded,
              Colors.orange,
            ),
          ),
          const SizedBox(width: 8), // Reduced spacing
          Expanded(
            child: _buildSummaryCard(
              '1,432 mi',
              'Total Distance',
              Icons.speed,
              Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.zero, // Remove default card margin
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0), // Reduced padding
        child: Column(
          mainAxisSize: MainAxisSize.min, // Use minimum space needed
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: color,
              size: 20, // Reduced icon size
            ),
            const SizedBox(height: 6), // Reduced spacing
            Text(
              value,
              style: const TextStyle(
                fontSize: 18, // Reduced font size
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 2), // Reduced spacing
            Text(
              label,
              style: TextStyle(
                fontSize: 11, // Reduced font size
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
              maxLines: 1, // Ensure single line
              overflow: TextOverflow.ellipsis, // Handle text overflow
            ),
          ],
        ),
      ),
    );
  }
}
