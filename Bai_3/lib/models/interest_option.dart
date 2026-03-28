import 'package:flutter/material.dart';

class InterestOption {
  final String title;
  final String subtitle;
  final IconData icon;
  bool selected;

  InterestOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.selected = false,
  });
}
