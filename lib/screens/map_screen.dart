import 'package:flutter/material.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  // Dummy data for vehicles
  final List<Vehicle> vehicles = [
    Vehicle(
      name: 'Vehicle 1',
      address: '123 Main St, Anytown USA',
      speed: 60,
      fuel: 75,
    ),
    Vehicle(
      name: 'Vehicle 2',
      address:
          '456 Elm St, Somecity USA, Long Address Example to test overflow',
      speed: 45,
      fuel: 30,
    ),
    Vehicle(
      name: 'Vehicle 3',
      address: '789 Oak St, Othertown USA',
      speed: 70,
      fuel: 90,
    ),
  ];

  int _currentVehicleIndex = 0;

  @override
  Widget build(BuildContext context) {
    final vehicle = vehicles[_currentVehicleIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Map View')),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.grey[200],
              child: const Center(child: Text('Map Goes Here')),
            ),
          ),
          _buildVehicleInfo(vehicle),
        ],
      ),
    );
  }

  Widget _buildVehicleInfo(Vehicle vehicle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            vehicle.name,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Address: ${vehicle.address}',
            style: const TextStyle(fontSize: 14, color: Colors.black87),
            overflow: TextOverflow.ellipsis, // Add this line
            maxLines: 2, // Add this line
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text('Speed: ${vehicle.speed} km/h'),
              const SizedBox(width: 16),
              Text('Fuel: ${vehicle.fuel}%'),
            ],
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildNavButton(Icons.arrow_back, 'Prev'),
                _buildNavButton(Icons.arrow_forward, 'Next'),
                _buildNavButton(Icons.person, 'You'),
                _buildNavButton(Icons.follow_the_signs, 'Follow'),
                _buildNavButton(Icons.streetview, 'Streetview'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavButton(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(icon),
            onPressed: () {},
            iconSize: 22, // Make icons slightly smaller
            padding: EdgeInsets.zero, // Reduce padding
            constraints: const BoxConstraints(), // Remove constraints
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 11), // Smaller font
          ),
        ],
      ),
    );
  }
}

class Vehicle {
  final String name;
  final String address;
  final int speed;
  final int fuel;

  Vehicle({
    required this.name,
    required this.address,
    required this.speed,
    required this.fuel,
  });
}
