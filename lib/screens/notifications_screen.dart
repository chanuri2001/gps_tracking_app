import 'package:flutter/material.dart';
import '../models/alert_model.dart';
import '../widgets/notification_item.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Mock data for notifications
    final List<Alert> notifications = [
      Alert(
        id: '1',
        vehicleId: 'bmw-x5',
        vehicleName: 'BMW X5',
        type: AlertType.movement,
        description: 'Check-In Alert (Movement Alert)',
        timestamp: DateTime.parse('2021-03-19 10:07:09'),
        isActive: true,
      ),
      Alert(
        id: '2',
        vehicleId: 'mercedes',
        vehicleName: 'MERCEDES',
        type: AlertType.hardCornering,
        description: 'Check-In Alert (Harsh Cornering Alert)',
        timestamp: DateTime.parse('2021-02-18 12:23:36'),
        latitude: 51.5007,
        longitude: -0.1246,
        location: '176 Tower Bridge Rd, Bermondsey, London, UK',
        isActive: true,
      ),
      Alert(
        id: '3',
        vehicleId: 'van',
        vehicleName: 'VAN',
        type: AlertType.movement,
        description: 'Check-In Alert (Movement Alert)',
        timestamp: DateTime.parse('2021-01-08 11:53:12'),
        isActive: true,
      ),
      Alert(
        id: '4',
        vehicleId: 'audi-a6',
        vehicleName: 'AUDI A6',
        type: AlertType.crash,
        description: 'Check-In Alert (Crash Detection)',
        timestamp: DateTime.parse('2020-12-18 03:23:51'),
        isActive: true,
      ),
      Alert(
        id: '5',
        vehicleId: 'truck',
        vehicleName: 'Truck',
        type: AlertType.powerCut,
        description: 'Check-In Alert (Power Cut Alert)',
        timestamp: DateTime.parse('2020-12-02 21:43:16'),
        isActive: true,
      ),
      Alert(
        id: '6',
        vehicleId: 'mini-van',
        vehicleName: 'MINI VAN',
        type: AlertType.crash,
        description: 'Check-In Alert (Crash Detection)',
        timestamp: DateTime.parse('2020-10-11 12:23:36'),
        isActive: true,
      ),
      Alert(
        id: '7',
        vehicleId: 'tesla',
        vehicleName: 'TESLA',
        type: AlertType.hardCornering,
        description: 'Check-In Alert (Harsh Cornering Alert)',
        timestamp: DateTime.parse('2020-09-10 14:09:03'),
        isActive: true,
      ),
      Alert(
        id: '8',
        vehicleId: 'truck-2',
        vehicleName: 'Truck',
        type: AlertType.powerCut,
        description: 'Check-In Alert (Power Cut Alert)',
        timestamp: DateTime.parse('2020-08-29 13:50:06'),
        isActive: true,
      ),
    ];

    return ListView.builder(
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        return NotificationItem(notification: notifications[index]);
      },
    );
  }
}
