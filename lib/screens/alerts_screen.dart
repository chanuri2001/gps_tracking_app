import 'package:flutter/material.dart';
import '../models/alert_model.dart';
import '../widgets/alert_toggle_item.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({Key? key}) : super(key: key);

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Mock data for alert types and their status
  final List<Map<String, dynamic>> alertTypes = [
    {
      'type': AlertType.movement,
      'label': 'Movement',
      'devices': 1,
      'enabled': true,
    },
    {
      'type': AlertType.ignition,
      'label': 'Igniton',
      'devices': 4,
      'enabled': true,
    },
    {
      'type': AlertType.overSpeed,
      'label': 'Over Speed & Underspeed',
      'devices': 2,
      'enabled': false,
    },
    {
      'type': AlertType.speedViolation,
      'label': 'Speed Violation',
      'devices': 3,
      'enabled': true,
    },
    {
      'type': AlertType.engineIdling,
      'label': 'Engine Idling',
      'devices': 6,
      'enabled': true,
    },
    {'type': AlertType.zone, 'label': 'Zone', 'devices': 1, 'enabled': false},
    {
      'type': AlertType.vibration,
      'label': 'Vibration',
      'devices': 3,
      'enabled': true,
    },
    {
      'type': AlertType.lowBattery,
      'label': 'Low Battery',
      'devices': 1,
      'enabled': true,
    },
    {
      'type': AlertType.hardCornering,
      'label': 'Hard Cornering',
      'devices': 5,
      'enabled': true,
    },
    {
      'type': AlertType.harshAcceleration,
      'label': 'Harsh Acceleration',
      'devices': 4,
      'enabled': true,
    },
    {
      'type': AlertType.hardBraking,
      'label': 'Hard Braking',
      'devices': 2,
      'enabled': true,
    },
  ];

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
    return Column(
      children: [
        TabBar(
          controller: _tabController,
          tabs: const [Tab(text: 'ALERTS'), Tab(text: 'NEW ALERT')],
          labelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
          indicatorWeight: 3,
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [_buildAlertsTab(), _buildNewAlertTab()],
          ),
        ),
      ],
    );
  }

  Widget _buildAlertsTab() {
    return ListView.builder(
      itemCount: alertTypes.length,
      itemBuilder: (context, index) {
        final alert = alertTypes[index];
        return AlertToggleItem(
          icon: _getAlertIcon(alert['type']),
          title: alert['label'],
          deviceCount: alert['devices'],
          isEnabled: alert['enabled'],
          onToggle: (value) {
            setState(() {
              alertTypes[index]['enabled'] = value;
            });
          },
          onDelete: () {
            // Handle delete
          },
        );
      },
    );
  }

  Widget _buildNewAlertTab() {
    return const Center(child: Text('New Alert Form - Not Implemented'));
  }

  IconData _getAlertIcon(AlertType type) {
    switch (type) {
      case AlertType.movement:
        return Icons.directions_car;
      case AlertType.ignition:
        return Icons.power_settings_new;
      case AlertType.overSpeed:
      case AlertType.underSpeed:
      case AlertType.speedViolation:
        return Icons.speed;
      case AlertType.engineIdling:
        return Icons.settings;
      case AlertType.zone:
        return Icons.location_on;
      case AlertType.vibration:
        return Icons.vibration;
      case AlertType.lowBattery:
        return Icons.battery_alert;
      case AlertType.hardCornering:
        return Icons.turn_right;
      case AlertType.harshAcceleration:
        return Icons.trending_up;
      case AlertType.hardBraking:
        return Icons.trending_down;
      case AlertType.powerCut:
        return Icons.power_off;
      case AlertType.crash:
        return Icons.car_crash;
    }
  }
}
