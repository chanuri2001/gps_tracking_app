import 'package:flutter/material.dart';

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

enum TripEventType { hardBraking, speeding, idling, rapidAcceleration }
