import 'package:flutter/material.dart';

import 'service_option.dart';

class Appointment {
  final DateTime date;
  final TimeOfDay time;
  final ServiceOption service;

  const Appointment({
    required this.date,
    required this.time,
    required this.service,
  });

  String get formattedDate {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }
}
