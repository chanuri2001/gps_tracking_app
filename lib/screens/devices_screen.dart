import 'package:flutter/material.dart';

class DevicesScreen extends StatefulWidget {
  const DevicesScreen({Key? key}) : super(key: key);

  @override
  State<DevicesScreen> createState() => _DevicesScreenState();
}

class _DevicesScreenState extends State<DevicesScreen> {
  // Mock devices data
  final List<Map<String, dynamic>> _devices = [
    {
      'id': 'dev-001',
      'name': 'BMW X5',
      'type': 'Car',
      'status': 'Moving',
      'lastUpdated': '2025-05-21 09:45:22',
      'battery': 95,
      'speed': 65,
      'location': 'Matara',
      'driver': 'John Smith',
      'image': 'bmw_x5.jpg',
    },
    {
      'id': 'dev-002',
      'name': 'Mercedes',
      'type': 'Car',
      'status': 'Stationary',
      'lastUpdated': '2025-05-21 08:30:15',
      'battery': 87,
      'speed': 0,
      'location': 'Colombo',
      'driver': 'Jane Doe',
      'image': 'mercedes.jpg',
    },
    {
      'id': 'dev-003',
      'name': 'Audi R8',
      'type': 'Car',
      'status': 'Offline',
      'lastUpdated': '2025-05-20 18:15:33',
      'battery': 0,
      'speed': 0,
      'location': 'Unknown',
      'driver': 'Mike Johnson',
      'image': 'audi_r8.jpg',
    },
    {
      'id': 'dev-004',
      'name': 'Van',
      'type': 'Van',
      'status': 'Idling',
      'lastUpdated': '2025-05-21 09:10:45',
      'battery': 78,
      'speed': 0,
      'location': 'Kandy',
      'driver': 'Robert Brown',
      'image': 'van.jpg',
    },
    {
      'id': 'dev-005',
      'name': 'Truck',
      'type': 'Truck',
      'status': 'Moving',
      'lastUpdated': '2025-05-21 09:30:12',
      'battery': 82,
      'speed': 55,
      'location': 'Jaffna',
      'driver': 'Sarah Wilson',
      'image': 'truck.jpg',
    },
    {
      'id': 'dev-006',
      'name': 'Mini Van',
      'type': 'Van',
      'status': 'Moving',
      'lastUpdated': '2025-05-21 09:25:18',
      'battery': 90,
      'speed': 45,
      'location': 'Galle',
      'driver': 'David Lee',
      'image': 'mini_van.jpg',
    },
    {
      'id': 'dev-007',
      'name': 'Tesla',
      'type': 'Car',
      'status': 'Charging',
      'lastUpdated': '2025-05-21 08:45:30',
      'battery': 60,
      'speed': 0,
      'location': 'Kaduwela',
      'driver': 'Emily Chen',
      'image': 'tesla.jpg',
    },
    {
      'id': 'dev-008',
      'name': 'Audi A6',
      'type': 'Car',
      'status': 'Stationary',
      'lastUpdated': '2025-05-21 07:55:10',
      'battery': 92,
      'speed': 0,
      'location': 'Kadawatha',
      'driver': 'Alex Turner',
      'image': 'audi_a6.jpg',
    },
    {
      'id': 'dev-009',
      'name': 'Volkswagen',
      'type': 'Car',
      'status': 'Moving',
      'lastUpdated': '2025-05-21 09:15:40',
      'battery': 88,
      'speed': 35,
      'location': 'Kaluthara',
      'driver': 'Lisa Garcia',
      'image': 'volkswagen.jpg',
    },
    {
      'id': 'dev-010',
      'name': 'BMW',
      'type': 'Car',
      'status': 'Idling',
      'lastUpdated': '2025-05-21 09:05:25',
      'battery': 85,
      'speed': 0,
      'location': 'Anuradhapura',
      'driver': 'Tom Wilson',
      'image': 'bmw.jpg',
    },
  ];

  // Filtered and sorted devices
  List<Map<String, dynamic>> _filteredDevices = [];

  // Filter options
  String _searchQuery = '';
  String _filterStatus = 'All';
  String _filterType = 'All';
  String _sortBy = 'Name';
  bool _sortAscending = true;

  // Available filter options
  final List<String> _statusOptions = [
    'All',
    'Moving',
    'Stationary',
    'Idling',
    'Offline',
    'Charging',
  ];
  final List<String> _typeOptions = ['All', 'Car', 'Van', 'Truck'];
  final List<String> _sortOptions = [
    'Name',
    'Status',
    'Battery',
    'Last Updated',
  ];

  @override
  void initState() {
    super.initState();
    _filteredDevices = List.from(_devices);
    _applyFilters();
  }

  void _applyFilters() {
    setState(() {
      _filteredDevices =
          _devices.where((device) {
            // Apply search filter
            if (_searchQuery.isNotEmpty) {
              final name = device['name'].toString().toLowerCase();
              final driver = device['driver'].toString().toLowerCase();
              final location = device['location'].toString().toLowerCase();
              final query = _searchQuery.toLowerCase();

              if (!name.contains(query) &&
                  !driver.contains(query) &&
                  !location.contains(query)) {
                return false;
              }
            }

            // Apply status filter
            if (_filterStatus != 'All' && device['status'] != _filterStatus) {
              return false;
            }

            // Apply type filter
            if (_filterType != 'All' && device['type'] != _filterType) {
              return false;
            }

            return true;
          }).toList();

      // Apply sorting
      _filteredDevices.sort((a, b) {
        var aValue;
        var bValue;

        switch (_sortBy) {
          case 'Name':
            aValue = a['name'];
            bValue = b['name'];
            break;
          case 'Status':
            aValue = a['status'];
            bValue = b['status'];
            break;
          case 'Battery':
            aValue = a['battery'];
            bValue = b['battery'];
            break;
          case 'Last Updated':
            aValue = a['lastUpdated'];
            bValue = b['lastUpdated'];
            break;
          default:
            aValue = a['name'];
            bValue = b['name'];
        }

        var comparison = 0;
        if (aValue is String && bValue is String) {
          comparison = aValue.compareTo(bValue);
        } else if (aValue is num && bValue is num) {
          comparison = aValue.compareTo(bValue);
        }

        return _sortAscending ? comparison : -comparison;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DEVICES'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black54,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // Add new device
              _showAddDeviceDialog();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchAndFilterBar(),
          _buildFilterChips(),
          Expanded(
            child:
                _filteredDevices.isEmpty
                    ? _buildEmptyState()
                    : _buildDevicesList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add new device
          _showAddDeviceDialog();
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSearchAndFilterBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search devices...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100],
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                  _applyFilters();
                });
              },
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: () {
                _showFilterDialog();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            if (_filterStatus != 'All')
              _buildFilterChip('Status: $_filterStatus', () {
                setState(() {
                  _filterStatus = 'All';
                  _applyFilters();
                });
              }),
            if (_filterType != 'All')
              _buildFilterChip('Type: $_filterType', () {
                setState(() {
                  _filterType = 'All';
                  _applyFilters();
                });
              }),
            if (_sortBy != 'Name' || !_sortAscending)
              _buildFilterChip(
                'Sort: $_sortBy ${_sortAscending ? '↑' : '↓'}',
                () {
                  setState(() {
                    _sortBy = 'Name';
                    _sortAscending = true;
                    _applyFilters();
                  });
                },
              ),
            if (_filterStatus != 'All' ||
                _filterType != 'All' ||
                _sortBy != 'Name' ||
                !_sortAscending)
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    _filterStatus = 'All';
                    _filterType = 'All';
                    _sortBy = 'Name';
                    _sortAscending = true;
                    _searchQuery = '';
                    _applyFilters();
                  });
                },
                icon: const Icon(Icons.clear, size: 16),
                label: const Text('Clear All'),
                style: TextButton.styleFrom(foregroundColor: Colors.blue),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, VoidCallback onDelete) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blue.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.blue)),
          const SizedBox(width: 4),
          InkWell(
            onTap: onDelete,
            child: const Icon(Icons.close, size: 16, color: Colors.blue),
          ),
        ],
      ),
    );
  }

  Widget _buildDevicesList() {
    return ListView.builder(
      itemCount: _filteredDevices.length,
      itemBuilder: (context, index) {
        final device = _filteredDevices[index];
        return _buildDeviceCard(device);
      },
    );
  }

  Widget _buildDeviceCard(Map<String, dynamic> device) {
    Color statusColor;
    IconData statusIcon;

    switch (device['status']) {
      case 'Moving':
        statusColor = Colors.green;
        statusIcon = Icons.directions_car;
        break;
      case 'Stationary':
        statusColor = Colors.red;
        statusIcon = Icons.location_on;
        break;
      case 'Idling':
        statusColor = Colors.amber;
        statusIcon = Icons.hourglass_empty;
        break;
      case 'Offline':
        statusColor = Colors.grey;
        statusIcon = Icons.offline_bolt;
        break;
      case 'Charging':
        statusColor = Colors.blue;
        statusIcon = Icons.battery_charging_full;
        break;
      default:
        statusColor = Colors.grey;
        statusIcon = Icons.device_unknown;
    }

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          // Navigate to device details
          _showDeviceDetailsDialog(device);
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      device['type'] == 'Car'
                          ? Icons.directions_car
                          : device['type'] == 'Van'
                          ? Icons.airport_shuttle
                          : Icons.local_shipping,
                      size: 30,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          device['name'],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Driver: ${device['driver']}',
                          style: TextStyle(
                            fontSize: 14,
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
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: statusColor),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(statusIcon, size: 14, color: statusColor),
                        const SizedBox(width: 4),
                        Text(
                          device['status'],
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: statusColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildDeviceInfoItem(
                      Icons.speed,
                      'Speed',
                      '${device['speed']} mph',
                    ),
                  ),
                  Expanded(
                    child: _buildDeviceInfoItem(
                      Icons.battery_full,
                      'Battery',
                      '${device['battery']}%',
                    ),
                  ),
                  Expanded(
                    child: _buildDeviceInfoItem(
                      Icons.access_time,
                      'Updated',
                      _formatTime(device['lastUpdated']),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      device['location'],
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDeviceInfoItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.devices_other, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'No devices found',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _searchQuery.isNotEmpty ||
                    _filterStatus != 'All' ||
                    _filterType != 'All'
                ? 'Try adjusting your filters'
                : 'Add a device to get started',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),
          if (_searchQuery.isNotEmpty ||
              _filterStatus != 'All' ||
              _filterType != 'All')
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _filterStatus = 'All';
                  _filterType = 'All';
                  _sortBy = 'Name';
                  _sortAscending = true;
                  _searchQuery = '';
                  _applyFilters();
                });
              },
              icon: const Icon(Icons.clear),
              label: const Text('Clear Filters'),
            )
          else
            ElevatedButton.icon(
              onPressed: () {
                _showAddDeviceDialog();
              },
              icon: const Icon(Icons.add),
              label: const Text('Add Device'),
            ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder:
          (context) => StatefulBuilder(
            builder: (context, setDialogState) {
              return AlertDialog(
                title: const Text('Filter Devices'),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Status',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children:
                            _statusOptions.map((status) {
                              return ChoiceChip(
                                label: Text(status),
                                selected: _filterStatus == status,
                                onSelected: (selected) {
                                  setDialogState(() {
                                    _filterStatus = selected ? status : 'All';
                                  });
                                },
                              );
                            }).toList(),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Type',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children:
                            _typeOptions.map((type) {
                              return ChoiceChip(
                                label: Text(type),
                                selected: _filterType == type,
                                onSelected: (selected) {
                                  setDialogState(() {
                                    _filterType = selected ? type : 'All';
                                  });
                                },
                              );
                            }).toList(),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Sort By',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children:
                            _sortOptions.map((sort) {
                              return ChoiceChip(
                                label: Text(sort),
                                selected: _sortBy == sort,
                                onSelected: (selected) {
                                  setDialogState(() {
                                    _sortBy = selected ? sort : 'Name';
                                  });
                                },
                              );
                            }).toList(),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Text(
                            'Sort Order:',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 16),
                          ChoiceChip(
                            label: const Text('Ascending'),
                            selected: _sortAscending,
                            onSelected: (selected) {
                              setDialogState(() {
                                _sortAscending = true;
                              });
                            },
                          ),
                          const SizedBox(width: 8),
                          ChoiceChip(
                            label: const Text('Descending'),
                            selected: !_sortAscending,
                            onSelected: (selected) {
                              setDialogState(() {
                                _sortAscending = false;
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text('CANCEL'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      _applyFilters();
                    },
                    child: const Text('APPLY'),
                  ),
                ],
              );
            },
          ),
    );
  }

  void _showAddDeviceDialog() {
    final nameController = TextEditingController();
    final driverController = TextEditingController();
    String selectedType = 'Car';

    showDialog(
      context: context,
      builder:
          (context) => StatefulBuilder(
            builder: (context, setDialogState) {
              return AlertDialog(
                title: const Text('Add New Device'),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          labelText: 'Device Name',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: driverController,
                        decoration: const InputDecoration(
                          labelText: 'Driver Name',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        value: selectedType,
                        decoration: const InputDecoration(
                          labelText: 'Device Type',
                          border: OutlineInputBorder(),
                        ),
                        items:
                            ['Car', 'Van', 'Truck'].map((type) {
                              return DropdownMenuItem<String>(
                                value: type,
                                child: Text(type),
                              );
                            }).toList(),
                        onChanged: (value) {
                          setDialogState(() {
                            selectedType = value!;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text('CANCEL'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (nameController.text.isNotEmpty &&
                          driverController.text.isNotEmpty) {
                        Navigator.of(context).pop();

                        // Add new device
                        setState(() {
                          final newDevice = {
                            'id': 'dev-${_devices.length + 1}',
                            'name': nameController.text,
                            'type': selectedType,
                            'status': 'Stationary',
                            'lastUpdated': DateTime.now().toString().substring(
                              0,
                              19,
                            ),
                            'battery': 100,
                            'speed': 0,
                            'location': 'New Device Location',
                            'driver': driverController.text,
                            'image': 'default.jpg',
                          };

                          _devices.add(newDevice);
                          _applyFilters();

                          // Show success message
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Device "${nameController.text}" added successfully',
                              ),
                              backgroundColor: Colors.green,
                            ),
                          );
                        });
                      } else {
                        // Show error message
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please fill in all fields'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    child: const Text('ADD'),
                  ),
                ],
              );
            },
          ),
    );
  }

  void _showDeviceDetailsDialog(Map<String, dynamic> device) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            contentPadding: EdgeInsets.zero,
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    color: Colors.blue,
                    width: double.infinity,
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 40,
                          backgroundColor: Colors.white,
                          child: Icon(
                            device['type'] == 'Car'
                                ? Icons.directions_car
                                : device['type'] == 'Van'
                                ? Icons.airport_shuttle
                                : Icons.local_shipping,
                            size: 40,
                            color: Colors.blue,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          device['name'],
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          device['type'],
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _buildDeviceDetailItem('Status', device['status']),
                        _buildDeviceDetailItem('Driver', device['driver']),
                        _buildDeviceDetailItem('Location', device['location']),
                        _buildDeviceDetailItem(
                          'Speed',
                          '${device['speed']} mph',
                        ),
                        _buildDeviceDetailItem(
                          'Battery',
                          '${device['battery']}%',
                        ),
                        _buildDeviceDetailItem(
                          'Last Updated',
                          device['lastUpdated'],
                        ),
                        _buildDeviceDetailItem('Device ID', device['id']),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildActionButton(
                              Icons.map,
                              'Track',
                              Colors.blue,
                              () {
                                Navigator.of(context).pop();
                                // Navigate to map screen
                              },
                            ),
                            _buildActionButton(
                              Icons.history,
                              'History',
                              Colors.green,
                              () {
                                Navigator.of(context).pop();
                                // Navigate to history screen
                              },
                            ),
                            _buildActionButton(
                              Icons.edit,
                              'Edit',
                              Colors.orange,
                              () {
                                Navigator.of(context).pop();
                                // Show edit dialog
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('CLOSE'),
              ),
            ],
          ),
    );
  }

  Widget _buildDeviceDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    IconData icon,
    String label,
    Color color,
    VoidCallback onPressed,
  ) {
    return InkWell(
      onTap: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  String _formatTime(String dateTimeString) {
    final dateTime = DateTime.parse(dateTimeString);
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}
