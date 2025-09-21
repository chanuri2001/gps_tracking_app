import 'package:flutter/material.dart';
import '../models/trip_model.dart';
import 'package:intl/intl.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Selected trip for detailed view
  Trip? _selectedTrip;

  // Date filter
  DateTime _selectedDate = DateTime.now();

  // Mock trip data
  final List<Trip> _trips = [
    Trip(
      id: '1',
      vehicleId: 'mercedes',
      vehicleName: 'Mercedes',
      startTime: DateTime.now().subtract(const Duration(hours: 5)),
      endTime: DateTime.now().subtract(const Duration(hours: 3, minutes: 25)),
      routeLength: 42.7,
      tripTime: const Duration(hours: 1, minutes: 35),
      averageSpeed: 27.5,
      topSpeed: 65.0,
      startLocation: 'Matara',
      endLocation: 'Colombo',
      points: [],
      fuelConsumption: 3.2,
      events: [
        TripEvent(
          time: DateTime.now().subtract(const Duration(hours: 4, minutes: 45)),
          type: TripEventType.hardBraking,
          location: 'Gampaha',
        ),
        TripEvent(
          time: DateTime.now().subtract(const Duration(hours: 4, minutes: 15)),
          type: TripEventType.speeding,
          location: 'Kaduwela',
          value: 72.5,
        ),
      ],
    ),
    Trip(
      id: '2',
      vehicleId: 'bmw',
      vehicleName: 'BMW X5',
      startTime: DateTime.now().subtract(const Duration(hours: 9)),
      endTime: DateTime.now().subtract(const Duration(hours: 7, minutes: 50)),
      routeLength: 28.3,
      tripTime: const Duration(hours: 1, minutes: 10),
      averageSpeed: 24.3,
      topSpeed: 58.0,
      startLocation: 'Galle',
      endLocation: 'Jaffna',
      points: [],
      fuelConsumption: 2.8,
      events: [
        TripEvent(
          time: DateTime.now().subtract(const Duration(hours: 8, minutes: 30)),
          type: TripEventType.idling,
          location: 'kaduwela',
          duration: const Duration(minutes: 12),
        ),
      ],
    ),
    Trip(
      id: '3',
      vehicleId: 'audi',
      vehicleName: 'Audi Q7',
      startTime: DateTime.now().subtract(const Duration(hours: 12)),
      endTime: DateTime.now().subtract(const Duration(hours: 11, minutes: 15)),
      routeLength: 18.5,
      tripTime: const Duration(minutes: 45),
      averageSpeed: 24.7,
      topSpeed: 52.0,
      startLocation: 'Kadawatha',
      endLocation: 'Colombo',
      points: [],
      fuelConsumption: 1.9,
      events: [],
    ),
    Trip(
      id: '4',
      vehicleId: 'mercedes',
      vehicleName: 'Mercedes',
      startTime: DateTime.now().subtract(const Duration(days: 1, hours: 5)),
      endTime: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
      routeLength: 65.2,
      tripTime: const Duration(hours: 2),
      averageSpeed: 32.6,
      topSpeed: 70.0,
      startLocation: 'Gampaha',
      endLocation: 'Nugegoda',
      points: [],
      fuelConsumption: 5.1,
      events: [
        TripEvent(
          time: DateTime.now().subtract(
            const Duration(days: 1, hours: 4, minutes: 30),
          ),
          type: TripEventType.speeding,
          location: 'Highway 101, Mile 45',
          value: 75.2,
        ),
        TripEvent(
          time: DateTime.now().subtract(const Duration(days: 1, hours: 4)),
          type: TripEventType.hardBraking,
          location: 'Highway 101, Mile 50',
        ),
        TripEvent(
          time: DateTime.now().subtract(
            const Duration(days: 1, hours: 3, minutes: 45),
          ),
          type: TripEventType.rapidAcceleration,
          location: 'Highway 101, Mile 55',
        ),
      ],
    ),
    Trip(
      id: '5',
      vehicleId: 'tesla',
      vehicleName: 'Tesla Model S',
      startTime: DateTime.now().subtract(const Duration(days: 1, hours: 10)),
      endTime: DateTime.now().subtract(const Duration(days: 1, hours: 9)),
      routeLength: 15.8,
      tripTime: const Duration(minutes: 35),
      averageSpeed: 27.1,
      topSpeed: 48.0,
      startLocation: 'Kottawa',
      endLocation: 'Trincomalee',
      points: [],
      fuelConsumption: 0.0, // Electric vehicle
      events: [],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _selectedTrip = _trips.first; // Select first trip by default

    // Listen for tab changes
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Get trips for the selected date
  List<Trip> get _filteredTrips {
    return _trips.where((trip) {
      return trip.startTime.year == _selectedDate.year &&
          trip.startTime.month == _selectedDate.month &&
          trip.startTime.day == _selectedDate.day;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () => _selectDate(context),
            tooltip: 'Select Date',
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterOptions(context),
            tooltip: 'Filter',
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'MAP'),
            Tab(text: 'TIMELINE'),
            Tab(text: 'TRIPS'),
          ],
          labelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
          indicatorWeight: 3,
        ),
      ),
      body: Column(
        children: [
          _buildDateHeader(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [_buildMapTab(), _buildTimelineTab(), _buildTripsTab()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      color: Colors.grey[100],
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                DateFormat('EEEE, MMMM d, yyyy').format(_selectedDate),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${_filteredTrips.length} trips',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () => _changeDate(-1),
                tooltip: 'Previous Day',
                iconSize: 20,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(width: 16),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () => _changeDate(1),
                tooltip: 'Next Day',
                iconSize: 20,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMapTab() {
    if (_selectedTrip == null) {
      return const Center(child: Text('No trip selected'));
    }

    return Stack(
      children: [
        // Placeholder for map
        Container(
          color: Colors.grey[200],
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.map, size: 64, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  'Trip Route Map',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${_selectedTrip!.startLocation} to ${_selectedTrip!.endLocation}',
                  style: TextStyle(color: Colors.grey[500], fontSize: 14),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),

        // Trip details at the bottom
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _selectedTrip!.vehicleName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      DateFormat(
                        'MMM d, h:mm a',
                      ).format(_selectedTrip!.startTime),
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.play_arrow,
                        color: Colors.green,
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Start',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            _selectedTrip!.startLocation,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Container(
                    width: 1,
                    height: 30,
                    color: Colors.grey[300],
                  ),
                ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.stop,
                        color: Colors.red,
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'End',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            _selectedTrip!.endLocation,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildTripStat(
                      '${_selectedTrip!.routeLength} mi',
                      'Distance',
                      Icons.straighten,
                    ),
                    _buildTripStat(
                      _formatDuration(_selectedTrip!.tripTime),
                      'Duration',
                      Icons.access_time,
                    ),
                    _buildTripStat(
                      '${_selectedTrip!.averageSpeed} mph',
                      'Avg Speed',
                      Icons.speed,
                    ),
                    _buildTripStat(
                      '${_selectedTrip!.fuelConsumption} gal',
                      'Fuel Used',
                      Icons.local_gas_station,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildControlButton(Icons.replay_30, '-30 sec'),
                    _buildControlButton(Icons.replay, 'Restart'),
                    _buildControlButton(Icons.play_arrow, 'Play'),
                    _buildControlButton(Icons.pause, 'Pause'),
                    _buildControlButton(Icons.stop, 'Stop'),
                    _buildControlButton(Icons.forward_30, '+30 sec'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineTab() {
    if (_filteredTrips.isEmpty) {
      return _buildEmptyState('No trips found for this date');
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final trip in _filteredTrips) ...[
          _buildTimelineTrip(trip),
          const SizedBox(height: 24),
        ],
      ],
    );
  }

  Widget _buildTimelineTrip(Trip trip) {
    // Combine trip start/end with events for timeline
    final timelineItems = <TimelineItem>[];

    // Add trip start
    timelineItems.add(
      TimelineItem(
        time: trip.startTime,
        title: 'Trip Started',
        subtitle: trip.startLocation,
        icon: Icons.play_arrow,
        iconColor: Colors.green,
      ),
    );

    // Add trip events
    for (final event in trip.events) {
      IconData icon;
      Color color;
      String title;
      String? subtitle;

      switch (event.type) {
        case TripEventType.hardBraking:
          icon = Icons.alarm;
          color = Colors.orange;
          title = 'Hard Braking';
          break;
        case TripEventType.speeding:
          icon = Icons.speed;
          color = Colors.red;
          title = 'Speeding';
          subtitle = '${event.value} mph';
          break;
        case TripEventType.idling:
          icon = Icons.hourglass_empty;
          color = Colors.amber;
          title = 'Idling';
          subtitle = 'Duration: ${_formatDuration(event.duration!)}';
          break;
        case TripEventType.rapidAcceleration:
          icon = Icons.trending_up;
          color = Colors.orange;
          title = 'Rapid Acceleration';
          break;
      }

      timelineItems.add(
        TimelineItem(
          time: event.time,
          title: title,
          subtitle: subtitle ?? event.location,
          icon: icon,
          iconColor: color,
        ),
      );
    }

    // Add trip end
    timelineItems.add(
      TimelineItem(
        time: trip.endTime,
        title: 'Trip Ended',
        subtitle: trip.endLocation,
        icon: Icons.stop,
        iconColor: Colors.red,
      ),
    );

    // Sort by time
    timelineItems.sort((a, b) => a.time.compareTo(b.time));

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTrip = trip;
          _tabController.animateTo(0); // Switch to map tab
        });
      },
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.directions_car,
                          color: Colors.blue,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            trip.vehicleName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            DateFormat('h:mm a').format(trip.startTime),
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      '${trip.routeLength} mi',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 8),
              for (int i = 0; i < timelineItems.length; i++) ...[
                _buildTimelineItem(
                  timelineItems[i],
                  isFirst: i == 0,
                  isLast: i == timelineItems.length - 1,
                ),
                if (i < timelineItems.length - 1) const SizedBox(height: 4),
              ],
              const SizedBox(height: 8),
              const Divider(),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Duration: ${_formatDuration(trip.tripTime)}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _selectedTrip = trip;
                        _tabController.animateTo(0); // Switch to map tab
                      });
                    },
                    icon: const Icon(Icons.map, size: 16),
                    label: const Text('View Map'),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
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

  Widget _buildTimelineItem(
    TimelineItem item, {
    required bool isFirst,
    required bool isLast,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 40,
              alignment: Alignment.center,
              child: Text(
                DateFormat('h:mm').format(item.time),
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ),
            const SizedBox(height: 4),
          ],
        ),
        Column(
          children: [
            Container(
              width: 20,
              alignment: Alignment.center,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: item.iconColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(item.icon, color: item.iconColor, size: 12),
              ),
            ),
            if (!isLast)
              Container(width: 1, height: 40, color: Colors.grey[300]),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (item.subtitle != null)
                Text(
                  item.subtitle!,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTripsTab() {
    if (_filteredTrips.isEmpty) {
      return _buildEmptyState('No trips found for this date');
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _filteredTrips.length,
      itemBuilder: (context, index) {
        final trip = _filteredTrips[index];
        return _buildTripCard(trip);
      },
    );
  }

  Widget _buildTripCard(Trip trip) {
    final isSelected = _selectedTrip?.id == trip.id;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTrip = trip;
          _tabController.animateTo(0); // Switch to map tab
        });
      },
      child: Card(
        elevation: 2,
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side:
              isSelected
                  ? const BorderSide(color: Colors.blue, width: 2)
                  : BorderSide.none,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.directions_car,
                      color: Colors.blue,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          trip.vehicleName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          DateFormat('MMM d, h:mm a').format(trip.startTime),
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${trip.routeLength} mi',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _formatDuration(trip.tripTime),
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.play_arrow,
                              size: 16,
                              color: Colors.green[700],
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                trip.startLocation,
                                style: const TextStyle(fontSize: 12),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.stop, size: 16, color: Colors.red[700]),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                trip.endLocation,
                                style: const TextStyle(fontSize: 12),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.speed, size: 16, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            'Avg: ${trip.averageSpeed} mph',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.local_gas_station,
                            size: 16,
                            color: Colors.grey[600],
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Fuel: ${trip.fuelConsumption} gal',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              if (trip.events.isNotEmpty) ...[
                const SizedBox(height: 12),
                const Divider(),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.warning_amber,
                      size: 16,
                      color: Colors.amber[700],
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${trip.events.length} event${trip.events.length > 1 ? 's' : ''} during this trip',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.amber[700],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _selectedTrip = trip;
                        _tabController.animateTo(1); // Switch to timeline tab
                      });
                    },
                    icon: const Icon(Icons.timeline, size: 16),
                    label: const Text('Timeline'),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _selectedTrip = trip;
                        _tabController.animateTo(0); // Switch to map tab
                      });
                    },
                    icon: const Icon(Icons.map, size: 16),
                    label: const Text('Map'),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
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

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.directions_car, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => _selectDate(context),
            icon: const Icon(Icons.calendar_today),
            label: const Text('Select Another Date'),
          ),
        ],
      ),
    );
  }

  Widget _buildTripStat(String value, String label, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Colors.blue),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildControlButton(IconData icon, String tooltip) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: IconButton(
        icon: Icon(icon),
        onPressed: () {},
        tooltip: tooltip,
        iconSize: 24,
        style: IconButton.styleFrom(
          backgroundColor: Colors.grey[200],
          foregroundColor: Colors.blue,
          padding: const EdgeInsets.all(8),
        ),
      ),
    );
  }

  Widget _buildTripInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes.remainder(60)}m';
    } else {
      return '${duration.inMinutes}m';
    }
  }

  String _formatDateTime(DateTime dateTime) {
    return DateFormat('MMM d, h:mm a').format(dateTime);
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _changeDate(int days) {
    setState(() {
      _selectedDate = _selectedDate.add(Duration(days: days));
    });
  }

  void _showFilterOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Filter Trips',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Text(
                'Vehicle',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildFilterChip('All Vehicles', true),
                  _buildFilterChip('Mercedes', false),
                  _buildFilterChip('BMW X5', false),
                  _buildFilterChip('Audi Q7', false),
                  _buildFilterChip('Tesla Model S', false),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Trip Duration',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildFilterChip('All Durations', true),
                  _buildFilterChip('< 30 min', false),
                  _buildFilterChip('30-60 min', false),
                  _buildFilterChip('1-2 hours', false),
                  _buildFilterChip('> 2 hours', false),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Events',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildFilterChip('With Events', false),
                  _buildFilterChip('Without Events', false),
                  _buildFilterChip('Speeding', false),
                  _buildFilterChip('Hard Braking', false),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('CANCEL'),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('APPLY'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterChip(String label, bool selected) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (bool selected) {
        // Handle filter selection
      },
      selectedColor: Colors.blue.withOpacity(0.2),
      checkmarkColor: Colors.blue,
    );
  }
}

// Helper class for timeline items
class TimelineItem {
  final DateTime time;
  final String title;
  final String? subtitle;
  final IconData icon;
  final Color iconColor;

  TimelineItem({
    required this.time,
    required this.title,
    this.subtitle,
    required this.icon,
    required this.iconColor,
  });
}

// Enhanced Trip model
class Trip {
  final String id;
  final String vehicleId;
  final String vehicleName;
  final DateTime startTime;
  final DateTime endTime;
  final double routeLength;
  final Duration tripTime;
  final double averageSpeed;
  final double topSpeed;
  final String startLocation;
  final String endLocation;
  final List<dynamic> points;
  final double fuelConsumption;
  final List<TripEvent> events;

  Trip({
    required this.id,
    required this.vehicleId,
    required this.vehicleName,
    required this.startTime,
    required this.endTime,
    required this.routeLength,
    required this.tripTime,
    required this.averageSpeed,
    required this.topSpeed,
    required this.startLocation,
    required this.endLocation,
    required this.points,
    this.fuelConsumption = 0.0,
    this.events = const [],
  });
}

// Trip event model
class TripEvent {
  final DateTime time;
  final TripEventType type;
  final String location;
  final double? value;
  final Duration? duration;

  TripEvent({
    required this.time,
    required this.type,
    required this.location,
    this.value,
    this.duration,
  });
}

// Trip event types
enum TripEventType { hardBraking, speeding, idling, rapidAcceleration }
