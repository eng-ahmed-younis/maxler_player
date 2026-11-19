import 'package:flutter/material.dart';

class MoreItem {
  final IconData icon;
  final String title;
  final String? subtitle;
  final String route;
  final String? badgeText;

  const MoreItem({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.route,
    this.badgeText,
  });
}