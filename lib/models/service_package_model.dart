import 'package:flutter/material.dart';

class ServicePackageOption {
  final String id;
  final String title;
  final String description;
  final double price;
  final String duration;
  final List<String> features;
  final String badge;
  final Color badgeColor;
  final IconData icon;
  final bool recommended;

  const ServicePackageOption({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.duration,
    required this.features,
    required this.badge,
    required this.badgeColor,
    required this.icon,
    this.recommended = false,
  });
}

class ServiceAddonOption {
  final String id;
  final String title;
  final String description;
  final double price;
  final IconData icon;

  const ServiceAddonOption({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.icon,
  });
}
